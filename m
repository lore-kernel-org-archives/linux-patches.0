Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868884;
	b=nOorT/zrMH6RX1m7jg2puv7iplLZIw+iAUiuBJS1Hk8Wttr4uEuJ9Ewy4PIhN0+d6Qm8
	 0AJl+ej4tJS1LhgfRH4ScAB8z9Mo30CNt5YnsJZRo/mzhD5sUsytI7iLb8fdHOX5GiA92
	 sPHCvt58Cypm/8ZOEU/KWBijCL1HVRx03EjMXCu9dL+5ujG2BnZvYqvsiudjunBDIDJTj
	 +cSb0xp5pj0tC7iOipVOlIyrQ2DTmiKN2QZGRIPiHghpZqbYfJzVaYXxJENuU8E+dQLFO
	 E2N9DD/HQ+rCmghtCguG6n1P7N1zkMk/HdMYBv2OIzY+xZQ0ufPdiR8JDD7ZnSnKqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3TSi6Z/tbHABAHg1Zl0YmclE46IuiJnj6fz9pNuD6RE=;
	b=nX+FnDDrTsodfjX0IGIPFvs9aOAKwPy4iNs7/Qc3398ATJlxJmdlym+qzIB7mX2qrnrm
	 uFdBvtjsBtvBenGE6Ej42fJIFMr9fGsZxMjM3WiF73CwhRISy9SQst7XnYGjkTLUe4Sbi
	 6AGDMcweTWd2TR9Lts+MVyjKGVUxrozJv56Oh6AmUbsI67fhwTWPGblq4pOJuPC//J4/M
	 9XN2ffskZszEQeP0I6RPXFYiL3W8FWbWeQl3spg62sLEMb8ymn4nZy7q/AyGFkOxRPKGx
	 81jXc7SsNBpwM74Y1cy6JfdqEAmafowgwYESflCnqFn1q6PrK7UoK4UzETAW4IPl5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GUtufA8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F7E606A31A;
	Mon, 21 Dec 2026 16:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GUtufA8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DCBE1F000D9;
	Mon, 21 Dec 2026 16:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868883;
	bh=3TSi6Z/tbHABAHg1Zl0YmclE46IuiJnj6fz9pNuD6RE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GUtufA8c5rRdOJRDSbnO7yYHl99NT2KqHwmdaPNXN8fkO4ecJuIIjlNpQ0IqcQMLa
	 y8s5JC6fa+fX6N0mEgiD79WH+khkKYEwbW8kGmVg9t/U/y2RYiVOqD8DrUapRDRPrC
	 BwcZBDkFlJuoTsUZy2ZXuAMNMdll0ztQDFPJEhJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 130/359] watchdog: qcom: do not modify the platform resource in probe
Date: Mon, 21 Dec 2026 16:50:30 +0100
Message-ID: <20261221155109.095519562@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

commit 8976478585cf71feae01b8986385ea4b8fc12466 upstream.

qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
the platform device's memory resource in place. That resource belongs to
the platform device and outlives any one probe call, so a second probe
starts from the already shifted range and adds the offset again: the nth
probe maps the registers at base + n * cpu-offset, and the driver then
accesses the wrong address.

A device is probed again after an unbind and rebind through sysfs, after
the module is unloaded and loaded again, or if probe fails after the
resource was changed and the device is bound again. The driver is
tristate and does not suppress bind attributes. The SoCs whose device
tree sets cpu-offset and provides the clock the driver needs are
apq8064, ipq8064 and msm8960.

Map a local copy of the resource instead, and leave the platform
resource unchanged. The first probe maps the same range as before.

Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
Cc: stable@vger.kernel.org
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/qcom-wdt.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -251,6 +251,7 @@ static int qcom_wdt_probe(struct platfor
 	struct device *dev = &pdev->dev;
 	struct qcom_wdt *wdt;
 	struct resource *res;
+	struct resource cpu_res;
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
@@ -275,10 +276,12 @@ static int qcom_wdt_probe(struct platfor
 	if (of_property_read_u32(np, "cpu-offset", &percpu_offset))
 		percpu_offset = 0;
 
-	res->start += percpu_offset;
-	res->end += percpu_offset;
+	/* Do not modify the platform resource: probe can run again */
+	cpu_res = *res;
+	cpu_res.start += percpu_offset;
+	cpu_res.end += percpu_offset;
 
-	wdt->base = devm_ioremap_resource(dev, res);
+	wdt->base = devm_ioremap_resource(dev, &cpu_res);
 	if (IS_ERR(wdt->base))
 		return PTR_ERR(wdt->base);
 


