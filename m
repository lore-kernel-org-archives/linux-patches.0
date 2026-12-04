Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385758;
	b=ZJ+Tbi9AywRiGuSnZcNiy/+KrrLqyliwMRtS85ZKtfsTgokn57N7iRKYMwINVx3CMgQ1
	 1yU+ccDleZIuPkgjAshZ0LxP17WLORNRQ/fVHHjqVueNt02x9yi09LFM3Rbt5ZailfQYF
	 ppxwfR3hzlitFDTCTyzzEYX8rnEsToC7xSzIiuYYxVDBDVF+5Bo8aEJHYkDT2YPsnTGCF
	 Uj3j/zSepx2zw3N81r8yU6vx6UFq3IDQyZnlrcMBxxXCVfdNYs6q6abqQKm7y4GYe0j/O
	 Beq6EYmczfim8nlVNHIZ1hjwrOm6kltvlA9FYf5TiR+3LyJVhMzhPnVleBUrGJmuEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ARGOUDXejr2g+rQb23cVsie1weUlQwYVPwffbihsNs=;
	b=cfY/6iniVBuRZPUZx5TQ4VX3rguKu46tYXJ5VNP9vcVO5D9JTdEuHeycOunlJhdny6au
	 6QEvF09Pd9X5GnhUUKGzV0T/Q/qsqe5K97zlOr9m+hcN+NRV4zkfj7OSnMeefkd67bp0j
	 Xmy1WxQOtxOjWsPSQ/973eh1J1hm3nNcJonPTzbZCYMWbpAWuYEipE9Je35Lwbpy2nToO
	 90xLv0ntEkNl+HyyxnBsIhViD2pDytfJxlu78yJKlCTx3f7700LJbWo0kCgLmgbaCBZxd
	 l5O0UMOpi7UetJ/Vm8b4jUebROoihA1PACttd5WnO5GwqFzLRUPSkoFg0eFYYGCBi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XSjz8r6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E48606A322;
	Fri,  4 Dec 2026 12:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XSjz8r6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91C751F000C2;
	Fri,  4 Dec 2026 12:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385758;
	bh=8ARGOUDXejr2g+rQb23cVsie1weUlQwYVPwffbihsNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XSjz8r6MmcWYyYlm8WigJhFhboCUKrElE0Fqy7fQbWL03NiURgw5c0gl/zuikjIxd
	 YbjivaOAudbCRxPTonHHRQbXQixG4ahu54kxWr4DNK0hE3Bs/7deG+YCSMjmOgim5q
	 O45hiYekTxEV/hDk1i0SIvZxq7nlpiRg9KKKcf/o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.6 0683/1167] iio: dac: mcp4725: Update the cached DAC value only on success
Date: Fri,  4 Dec 2026 19:01:50 +0900
Message-ID: <20261204100719.855315520@linuxfoundation.org>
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

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

commit 098a4c37dc8815ea941866179220394e4d182c67 upstream.

mcp4725_write_raw() updates dac_value even if mcp4725_set_value() rejects
the requested value or reports an I2C transfer error. After writing 1000,
a rejected write of 4096 returns -EINVAL without an I2C transfer, but
out_voltage0_raw reports 4096. A later powerdown exit sends 00 00 instead
of the 03 e8 frame for the last successful value. The EEPROM store path
uses the same cache.

Return the setter error before updating dac_value. This keeps the last
successful software value for readback, powerdown exit and EEPROM writes.

Fixes: cf35ad61aca2 ("iio: add mcp4725 I2C DAC driver")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/dac/mcp4725.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/iio/dac/mcp4725.c
+++ b/drivers/iio/dac/mcp4725.c
@@ -354,6 +354,8 @@ static int mcp4725_write_raw(struct iio_
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		ret = mcp4725_set_value(indio_dev, val);
+		if (ret)
+			return ret;
 		data->dac_value = val;
 		break;
 	default:


