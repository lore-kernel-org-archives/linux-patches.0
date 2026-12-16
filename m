Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438759;
	b=N1kmwb0xc6l2a9u0xZWLKJauDJarz1jVlUaeilRz/xSlRd3RE6Kw9p2BqJ/COkRyN03+
	 A3rwrO4UR9qM82o2BXvK+Sdr2Du/gpH0mXmtq7qDONSU+RJQ+f1UuJwD8DBcQst2CREOS
	 9fWtzaj6n7cD53cVxYpDVo42kYPI7GOM4LV419nTMTVECNz96/vhRMdrvStgmDoQWwPC1
	 zjgt/Ga3B5E5FS2bOhArRcWbyYjZlsPc3N3qQoBeI0WBVeiduxjR081vWn6DXXQomCvkk
	 KIBc/fUnzcPJhpjisiYnd+IaRAnU5DjlP9PkleCSvlfLmqXvqGuKvE6Ko6xGhTnEkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8FRXLh4umZNYWlqUKSNUqTH6p4fo30HRLb9NlCPKLrA=;
	b=vg4BshT2W4v2xB21PRjMyHC3xqiI5M34msaS4U6FAUKUuCVHE3NEYTG3DZvl+3olUPbf
	 3wb+qj6C+WMznVxcp3XmGlD8K356d/O1/LI7TEnq1gfqqhY988ehpDAvEhRxEwij61lV+
	 Nt+8gSiA84j30zNFC+ET0YGlZ+NHZNrwuQ0BPxWSZpFuCHJ3cp2LvKAQnbgC5LYbjMf0s
	 GXL0qAVpx5wOVWjWE74M3sMnCfYzh/67R5qn+8G48Wklin2nyjciJvCxzcpW5FezNndDa
	 2tmy38qDGR6pIvwTBYRYGHdzLDOzEgqYv4KPtLiE8IPdhhRrE/0NWbUm+87HsPIDACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLnXTcvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFA9606A31D;
	Wed, 16 Dec 2026 16:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLnXTcvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE491F00936;
	Wed, 16 Dec 2026 16:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438759;
	bh=8FRXLh4umZNYWlqUKSNUqTH6p4fo30HRLb9NlCPKLrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jLnXTcvd0X796Zxo9UQllaKToPhMXFmaALomTLCXDiY0AoDSxJHvTcd3E0ovhiphQ
	 oMkbfuRTpivU8oSE+6VHYV7ddTIqrVhB9+ulimKu73FrSwqvgOsUyscnKFfpOJXZG/
	 cKQWmCLyb4xbR4LkuwiVyF/dDJ9/4P2j+iYEg82U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lechner <dlechner@baylibre.com>,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 457/986] hwmon: (da9052) Tie the tsiref regulator to the hwmon device
Date: Wed, 16 Dec 2026 15:45:16 +0100
Message-ID: <20261216145340.034217724@linuxfoundation.org>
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

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

commit 425756f937f134d175b5fe263581d8db90fa1afd upstream.

da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
the parent MFD device, because the tsiref supply is described in the
PMIC node. The reference and the enable then belong to the parent and
are not dropped when the probe fails later or when the hwmon driver is
unbound. Every new bind enables the regulator once more.

Look the regulator up on the parent, but enable it with the plain
calls and disable and put it from a devm action of the hwmon device.

Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
Cc: stable@vger.kernel.org
Reviewed-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Link: https://patch.msgid.link/20261203-s2p-lpr-hwmon-v2-1-8d808e44d20e@mbzuai.ac.ae
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/da9052-hwmon.c |   44 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/da9052-hwmon.c
+++ b/drivers/hwmon/da9052-hwmon.c
@@ -391,6 +391,47 @@ static irqreturn_t da9052_tsi_datardy_ir
 	return IRQ_HANDLED;
 }
 
+static void da9052_tsiref_disable(void *data)
+{
+	struct regulator *tsiref = data;
+
+	regulator_disable(tsiref);
+	regulator_put(tsiref);
+}
+
+/*
+ * The tsiref supply is a property of the parent node, so look it up there,
+ * but let this device own the reference and the enable.
+ */
+static int da9052_tsiref_get_enable_read_voltage(struct device *dev)
+{
+	struct regulator *tsiref;
+	int ret;
+
+	/*
+	 * The supply is not optional. As in
+	 * devm_regulator_get_enable_read_voltage(), use
+	 * regulator_get_optional() to fail with -ENODEV here instead of
+	 * getting a dummy regulator and failing later with -EINVAL in
+	 * regulator_get_voltage().
+	 */
+	tsiref = regulator_get_optional(dev->parent, "tsiref");
+	if (IS_ERR(tsiref))
+		return PTR_ERR(tsiref);
+
+	ret = regulator_enable(tsiref);
+	if (ret) {
+		regulator_put(tsiref);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(dev, da9052_tsiref_disable, tsiref);
+	if (ret)
+		return ret;
+
+	return regulator_get_voltage(tsiref);
+}
+
 static int da9052_hwmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -413,8 +454,7 @@ static int da9052_hwmon_probe(struct pla
 		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
 
 	if (hwmon->tsi_as_adc) {
-		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
-								   "tsiref");
+		tsiref_uv = da9052_tsiref_get_enable_read_voltage(dev);
 		if (tsiref_uv < 0)
 			return dev_err_probe(dev, tsiref_uv,
 					     "failed to get tsiref voltage\n");


