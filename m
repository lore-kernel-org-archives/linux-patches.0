Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433373;
	b=iTLAxVP8FrI12+9w/RRMMDjCfw4r8U1B4U+fGC6x131FimVd5Txdn3Rd9wyYCW52/eDg
	 zXkVBitX4EnR1/CXn8i5w2IFjKQL919g8kcbIT/GP5L2bH7keg0fJbTFZNPCtbbuLfba6
	 2wj8qPnDcDkRKSUS9JNQ4QkT9xsuf0NbKVDshgSEHgB7BFvDQRN79aQcIQPOQHZEmKtW+
	 JJ1v01PoQHKrSofLgZvD+qpwMdNM1+aYeBENR4chewCndGi1GqH4CmbdE7bWBAIAU1qp/
	 HaqN4AZoSmT5YbR6bWDo9PZnNqAKbbFsi6lAW7c9HhvpC7YqwInB74Fp2EnlB57tovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IC74Fa+pOJHiVmyqOMKVmJQRO86PN3RRnsNripeiE+c=;
	b=UkbNXSl/mQmLDqwNbNAkTYx/xWPF8wGs64X3DvwrT3+ew5inXJiosd+9wp5lEBU0yLHm
	 wehFlnaRwk/gAFjTWdrv08sA3l/u1ZekMvRA1x4H3V1YxjyXYPCa++4xtjNKo45eBi57j
	 8l1PhHWAxqpnPkx0EC0XtqD69GYVMtWfqOdAZHMAf0ZV+um8AVyiHQiW1Zif5GOMjX+iI
	 3cbCZAZlyLvgcWzzM8gEhwhAU1m2KC1+OSro3Oeg1MB9ZU+GHpn3XeraJz1GpJUFnb/1D
	 6Wc7zHIhuNisrHmFogB/XT2mcG0Lsrv8QWOD3enXGRftB6bvrI00j5EZupbNZaMsH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aHDK4xkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77591606A31D;
	Wed, 16 Dec 2026 15:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aHDK4xkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5151F00936;
	Wed, 16 Dec 2026 15:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433373;
	bh=IC74Fa+pOJHiVmyqOMKVmJQRO86PN3RRnsNripeiE+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aHDK4xkDBrKRFCuk1NQDKuGudcH/7/bDTtdymSVwpu20oXA2Fjb03jgOZ7OPK4F3/
	 RJR/OT1X/NCiLH3s1tZoN1TTM7CSKtqr0b/5EThSbVxDQgJq/FyWvHhaRPdIohyk2y
	 4zlAyAXw+svIuaHG0YkLLax5g6KqOUi1X8rBJmLA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0181/1124] iio: adc: qcom-spmi-adc5-gen3: Reuse IIO device ID for ADC_TM aux device
Date: Wed, 16 Dec 2026 15:38:42 +0100
Message-ID: <20261216145347.089933584@linuxfoundation.org>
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

From: Loic Poulain <loic.poulain@oss.qualcomm.com>

[ Upstream commit 25d15b4192b9ae45be61670b5424721f5a0e0cf2 ]

adc5_gen3_add_aux_tm_device() never sets the auxiliary device id, so
every ADC5 Gen3 instance with at least one qcom,adc-tm channel tries
to register the same device name. With ADC_TM channels on more than
one PMIC, the second instance to probe fails:

  sysfs: cannot create duplicate filename '/bus/auxiliary/devices/qcom_spmi_adc5_gen3.adc5_tm_gen3.0'
  ...
  auxiliary qcom_spmi_adc5_gen3.adc5_tm_gen3.0: adding auxiliary device failed!: -17
  qcom-spmi-adc5-gen3 c400000.spmi:pmic@8:adc@7200: error -EEXIST: Failed to add auxiliary TM device

The ADC probe then fails as a whole, so that PMIC loses both its IIO
channels and its thermal zones. This shows up on Nord, which has
thermistor channels on two PMAU0102 PMICs.

Each ADC instance already has a unique IIO device ID. Use it as the
auxiliary device id instead of allocating one from a separate driver-wide
IDA, which removes the custom ID allocation and release handling. The
ADC_TM driver matches on the device name only, so the instance number
does not affect binding.

Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index c68c6c5f6aca0..a23eb5c9096d7 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -610,7 +610,7 @@ static void adc5_gen3_delete_aux(void *data)
 
 static void adc5_gen3_aux_device_release(struct device *dev) {}
 
-static int adc5_gen3_add_aux_tm_device(struct adc5_chip *adc)
+static int adc5_gen3_add_aux_tm_device(struct adc5_chip *adc, int id)
 {
 	struct tm5_aux_dev_wrapper *aux_device;
 	int i, ret, i_tm = 0;
@@ -620,6 +620,7 @@ static int adc5_gen3_add_aux_tm_device(struct adc5_chip *adc)
 		return -ENOMEM;
 
 	aux_device->aux_dev.name = "adc5_tm_gen3";
+	aux_device->aux_dev.id = id;
 	aux_device->aux_dev.dev.parent = adc->dev;
 	aux_device->aux_dev.dev.release = adc5_gen3_aux_device_release;
 
@@ -799,7 +800,7 @@ static int adc5_gen3_probe(struct platform_device *pdev)
 		return ret;
 
 	if (adc->n_tm_channels > 0) {
-		ret = adc5_gen3_add_aux_tm_device(adc);
+		ret = adc5_gen3_add_aux_tm_device(adc, iio_device_id(indio_dev));
 		if (ret)
 			dev_err_probe(dev, ret,
 				      "Failed to add auxiliary TM device\n");
-- 
2.53.0



