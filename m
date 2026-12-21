Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870127;
	b=nOQuzuEWEtcXsEkLhZ5LXu4kBrL5tdtthjlrSykk2rpcQaE1//crMwLbA04hZXqbVUUu
	 hinTyQfXJG7E3kWRx2xAH2Oa4szIII7QIPh2cU8qusW/p1mVfPmxVCKHCloGdstzzxF9/
	 w8mJnx8/bF/BJcAzHDYgXEMKE9w/yjoXFncaElyi++uJbLn1guWSwgQFUq39uGv6gAfEv
	 ID5UL9LJi40he8nnEXCJlIRx5wdz6tsupRnKCueiwEmDVRQ85fcXnnKdh0mttV2HYyBOM
	 pFPWB2+ZUhnVZ0Z8v5m4ae5Xh8kpVDvuSRs2flfjkdty0kWlg3PLt74kYqI9rrhYeRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s1ugmRrOFbllPqBYbP7dwh/U4vn53IWgyongZOYim8g=;
	b=xNfqR9YE8DFU4x8DSmGga/+pLvy6apT6EMGLLXCLNRISpp04sapHbm+sYuJ5N/ORUcGQ
	 vGQk5FalY76kVTttOlQ0wMHAGDmwmehQtQOq8gZ1W4VAGEu5BwhDZXC3ZGu2plkY743kJ
	 1iVNikmu3R6k8i09QVqbTfnP1CcfFzzm1vwHgCVwsqr8df5SxbwzVneVo+HzlVNjQwO9a
	 H5qNnnmHs5WgdMxcT32R9KaHf2lkuN4G2qfQI8ITkecRhi8VszZy9MH1U6ghrBlyVPRq3
	 ekIFrebuQsY6LWUOWoOBNuGswB1oi3Cv73VrX2Sz3BwjVl2imFkeujbxZgGQbflcxhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNKSQTVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C87606A31A;
	Mon, 21 Dec 2026 16:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNKSQTVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB7F1F000D9;
	Mon, 21 Dec 2026 16:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870127;
	bh=s1ugmRrOFbllPqBYbP7dwh/U4vn53IWgyongZOYim8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gNKSQTVHMFMQWKJXG/fKpTW1QfPRy7WlnRYxCOFhMrJihGi9wkVRscdICp/OjssIF
	 +PzNbMHBKUvcJTjWpB3RWQxDeM4NMJlKLISwzE3KNQaUCEkPfxyjIS3vFNpq+xg8QD
	 dzq7VkNNjS3PRV0RJcwTs1YXtEbQuMKxY7fsWO2o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 310/336] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Mon, 21 Dec 2026 16:54:11 +0100
Message-ID: <20261221155110.586982349@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit d6353831588bdc225e0657a2c7b39e540c36dfa1 ]

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/npcm750-pwm-fan.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -930,7 +930,6 @@ static int npcm7xx_pwm_fan_probe(struct
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -985,13 +984,18 @@ static int npcm7xx_pwm_fan_probe(struct
 	npcm7xx_fan_init(data);
 
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret) {


