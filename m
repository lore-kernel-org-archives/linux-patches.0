Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388573;
	b=aXKL/O2DiPh7uRC7hzX7tjGaZodm10ZLdrbQS1MotgO1sSnnu0Pen3MnkJ2IuTI+HEOp
	 /5twjESkMMaVHnnyfiH0Ik7I8SLazYFJwD5MNnl1Z14rwC//whtPwCUBZNsCb4oUoZ4xB
	 OsFMLnDcvtlmrEIJ+HnxQ9Bx7LKMM03wjtruJ5gvuS/QDFrf6opl6ov1AbMjo0onwMwtF
	 +rNT2GXi1GO9YE7FQ6j5woTect59O/G+oaKpfy49B8noorLXeVFmBKfvZd4cLYcOXHOOM
	 0t7qQMPVoPsHCHKjarBcMIHyMqQgfTwyx6mlUZC3zUlZ51wYKn5x8oOYtLQq/J+t0vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p6/FvErTIAdjxjroL8d+2R138Nl+L0M9thP3lzP2dVo=;
	b=N3D+O1aGhpGcj9puzzLh10wvjkUja4EjPOoSFDhQGur5yneBserbGxDPBiXxYk1MIHvM
	 ItT9YD7T4xIUMLfWbaQXjL1KyTVuU6iwZcbGOMRTKMmRChMlsWwrAho68K/+uAcQg8pp2
	 /toQBOoEfj1hdUg2WKxEe9WvoplZqWwmRLT038m60amfR0z9B9BPMtiz8lKkpBMlbWAQa
	 pByaVBv3TOrujDHXhpnUp2GTmGGVk/K+XwsuzMNzB2ToGww+dQgDN8ioKfusBp/y8DTWg
	 iUsXW4EoGhMwQMSPCS8SYI0x0U9YgE/C6exlHyZdPFme5T9wyI1O2N0FewjG8IhaTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I4ptV+fU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D348606A322;
	Fri,  4 Dec 2026 12:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I4ptV+fU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAA91F000C2;
	Fri,  4 Dec 2026 12:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388573;
	bh=p6/FvErTIAdjxjroL8d+2R138Nl+L0M9thP3lzP2dVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I4ptV+fUqn3CxXSu5jsFCZbSC9rs6KubFTcEommUC3zqQd5YL0MoLN8sqYVVMwp2J
	 w+0AR2agsE0pGTz6gxdC+vb2txw3eiqWgBse8DWfqyVe/UGT+uaPFvhCWfOtGgWZmC
	 pFd6e8yzqT5n2nGHYOqsHDbm+C+r+9rAOJhFdQo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0630/1059] iio: dac: mcp4725: Update the cached DAC value only on success
Date: Fri,  4 Dec 2026 19:02:41 +0900
Message-ID: <20261204100700.410507810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


