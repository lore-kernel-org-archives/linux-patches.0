Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441393;
	b=Exyz8ZmTS494xXApg5oWFCYLqvzh71ai0QWUWILEUcOpmKhPvfafxtfkmqeXuWd3MWQq
	 ojdP/kH+JjjllWLCSMffac2IvvopsHDtz2SmZvx3OlJLwTdlMJmZIO3sXCUhPcu5KSIRB
	 C0hjaZf3N2v+XCslMrFYF83Z0x7hrvtBkiKWVGMnzNKZFAYqgGKZf8K/6/AzXwvVRs6I9
	 coPz87rUFTGb9SLv91RARmiPVvMlReJhubzlp17mkzDMJaxwxaZPnB+9NGz9jNTS35U7M
	 1iTA+VBi379JPRI/KD/Qj/LOA5dBsP9TL/GzI4bq1kOpr6hJt6Q10zPHoJ0f3A8twjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EzH1Ps5+wWmeJ9Y9OYI12BMeW9t7K3a+xdFbHroL6Vw=;
	b=kM8BARR5D84+gJXiYA/0crXmxd9n/x89vX01gQupegIHKbb8aoFl23FvRwXXudakWtdf
	 ixX5XcI1/bHi5sC6MnsUMLWvyK2AiSMQStvK/hSvnHk6Hcr/gy4jqhl/MG05kpUtdMm8R
	 kV/BGCL1PGCZL1qOevQ0RLDNN8RFnn2kE2VweT1uxKZUO2ugD2SWTTZJ1lyMeCO2oS3dW
	 LMo17ep9JiGC19ZJd04rGT8BsKCyoapDuNVyA88rKZZTCda42d80C3c+N4f5I+1TYQKUr
	 Oz2JN0VR9FwIPgrG/Nxz1OqHnj4uVCmNaWDbC0DeW8G9ynu3vxF3JaDoEmx++I3SWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQBPZRAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E40F606A320;
	Wed, 16 Dec 2026 17:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQBPZRAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDD61F00936;
	Wed, 16 Dec 2026 17:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441393;
	bh=EzH1Ps5+wWmeJ9Y9OYI12BMeW9t7K3a+xdFbHroL6Vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQBPZRAOjVzTwHIDR6cdh8SFFLvcQFwc4XpS0Cca6cJ+/ovZxQGGHn/6ssNF9dlYj
	 Qy0Oum5MAb0Kd7a8dVXa0I/0Sz42qrJjmChrLr4HGZEwB7b91swOPDCFGgVLnHeZ+k
	 oi2K0X7ghGW+sAdd3lzQfiqn1dNck6P/M0Hhk0Ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lechner <dlechner@baylibre.com>,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 408/747] hwmon: (da9052) Tie the tsiref regulator to the hwmon device
Date: Wed, 16 Dec 2026 15:47:58 +0100
Message-ID: <20261216145317.038518777@linuxfoundation.org>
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


