Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435048;
	b=uPAvwMNmIjdGqyQ5poVcgh1MuluorQuzHpIus9Zm08LSZHEiF3Nd24mpwLEduIxaWcxQ
	 GMVGV/1E57QDplWFsJqFZ19CY4ejEvMOlTOcG6ql4tJzpVdEJ+XNkV+/NF6GklJbz2qoa
	 n7NzkMpowl/1mEpJp5HfXPhrncQZADrhahuV4Q5v5HGr5QBcfS8KvxVHdnJLxjSoUOA0G
	 TXmZXTuddMa4TgeIj1D5NpBqB8xJt8cF1vACR6H7dhdJT9t4LXMRhuusGSkKVfxj4D609
	 fby4GC42G0rGpzeWCwMbY4h2CQQJofnmamPzVGtfi5GVS50mItjyft200UM08OShQ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WNer8e4zQLUMnbcBiDT/s9EBMFEVSdfO8/DOviqIDOI=;
	b=3f3NZdya/asJ7vriGBOY9PJEthvms6nqB4Cjk6zcoa48KWni4XmV4lJmFYAi2rzZPDLT
	 SIZX2+rn1cEi4h5x4BN+I++niAvIdL0PG0KIxg8LNyzw366VCesAbqQPTcs3YmLOSfvgz
	 s+ZQs/5Y2c8kJ/3erFwVIIVe8vIcm+nM0nvspLgmM4pz9AGTRPDjNKojTRk8M6+g/BarI
	 MrKLf+ydc7HHIca/dt2WCKR7cpVgPQFfNzKX9fNgb5iRJqnXdn8lqwMR0YIhxN5m3EpZs
	 KWHEjNTym9YjARPaSNzCDGL5/ZPwUlvBLkM1dLzN7AdGWR+L/ttsuovtpn6c20g/Ckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qT4mlAZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3D9606A31D;
	Wed, 16 Dec 2026 15:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qT4mlAZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45E21F0156A;
	Wed, 16 Dec 2026 15:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435048;
	bh=WNer8e4zQLUMnbcBiDT/s9EBMFEVSdfO8/DOviqIDOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qT4mlAZx9pMgscZ1Zv7iQKG+kiS5Zh2ZEI7PYa9Px67j5Pri9aJddDHthAdybkKAX
	 16POR3T24hiiwx/qVVNjkyCJDaacGmn16CfRgB89HO+5VxyJOWsyj4XrYgzTaZHUVW
	 SZQFsbm4rgX8zdM1aMEX3ccEDzVPFPa6abfBoprQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lechner <dlechner@baylibre.com>,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0534/1124] hwmon: (da9052) Tie the tsiref regulator to the hwmon device
Date: Wed, 16 Dec 2026 15:44:35 +0100
Message-ID: <20261216145355.875228460@linuxfoundation.org>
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


