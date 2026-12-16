Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433365;
	b=2/yhAjFtvZ5xGZFWM5VzMEeN86ujuknjZR31IaDLwW7QuyxxpJaKkWdQH00gAwwaRc3r
	 +uVGQQwzvCaDBD06QdRkvO6e2OE1+GQjHuUDzSQnCYEMU3ti0K8+QHYFyWRfOWDZQrRl2
	 rJChS7ZGRKuYVOv0WGKnyWnZ+A3LvP+wjcFiowdca/kNSI2bNgXM/yv6OuCo6ofb5Y+fy
	 IdIALuMIejAkn1l+rniDyB+sCU7QMBIHQO3LoRhgwUK13pbvX98gEnMVRjwarDJ+PaXeS
	 vtm4KZiKVL1RC9I1GtS59XE1sUJvani6zEeJSYJ6ocpCxeM0C944zSsWfQL3TsPDTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=beZH05UXuyg18enU9vXUvokuutK71J/Z9nPsho/hsgY=;
	b=VV71F+HL0WIxRMmaoaHnYEkCZ/h18AQnUtMVwBtBtyNasi4+Xs/mjzzrJFz1lkLAW8Cx
	 G1DJDssnFOIEZNRHQ231CjJuqqfzyBdk2fK8dGI/6kAfltvQ0kO/OZO0Y+eTBrIayYAOy
	 a4FYRiUU6uuVNZBSVlwgnpqFHDgYO8MtouLc9tKpyqyTwnziM6ue4UfGeSAb5td2bYfJ9
	 UA7rLfVPHv7YRvEZXWK0qumhMVfCvPLhKoU5b9jBgntMHPUzf8ju+zod3g3b74kzk6gOY
	 OLTCkoRB0htWO4CCjyHCvYp9A2gbrX645vdEL5UgPMjiAmXNwZ5/nyNTuVKibV4zHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk78vFuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7401D606A31D;
	Wed, 16 Dec 2026 15:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk78vFuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4CA1F00936;
	Wed, 16 Dec 2026 15:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433365;
	bh=beZH05UXuyg18enU9vXUvokuutK71J/Z9nPsho/hsgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zk78vFufyZsCeQ/Wb1Ufhh68/rIKi9OSg5pFNgjb8iqY35PF8l6t/5cPsZrX0boGO
	 JWVtHbDb/FDIKAx0m/t4gtjAGyDmvi9br68A58FZmP0TA144Tci1GEJBCbQqLmrCtM
	 2TftIe8mBNVTvrBfoLm+D7UJRII7UcjVTmYVtwZ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0178/1124] iio: adc: mcp3564: reject devices without match data
Date: Wed, 16 Dec 2026 15:38:39 +0100
Message-ID: <20261216145347.017660864@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit 1e50a03490120f1978c323741013457bc5c4582c ]

When the chip can't be identified from its ID registers, the driver
falls back to spi_get_device_match_data() and dereferences the result
unconditionally. That returns NULL for a device bound through
driver_override whose name isn't in the id table, causing an oops.

Return -ENODATA in that case.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/adc/mcp3564.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 259ac4ebdedf1..91796a47e412e 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -1204,6 +1204,9 @@ static int mcp3564_config(struct iio_dev *indio_dev, bool *use_internal_vref_att
 		 * try using fallback compatible in device tree to deal with some newer part number.
 		 */
 		adc->chip_info = spi_get_device_match_data(adc->spi);
+		if (!adc->chip_info)
+			return -ENODATA;
+
 		adc->have_vref = adc->chip_info->have_vref;
 	} else {
 		adc->chip_info = &mcp3564_chip_infos_tbl[ids];
-- 
2.53.0



