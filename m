Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433353;
	b=l211XBPa3TRw0LaKWxUw21/M/7X9MNfVpuV4XNsYX4r8ymKQctOory6e6FgvoykchH1H
	 Dfs2n8yJ1p+wA5uJOlzKv8VXfXiWs6TEgdHraAd4u5wRfgc0BktDAnuyn55ZpLkCFdpBK
	 cTuRiIsV/nRg68nFCHh56MfoNrJMirLd5QoccePFs3H2Yl0boPKACFu7RC5A1SCFXU/in
	 b9Kz7RgVcBrF7xDRggZCpPmmLRDDmY/D3W5/RHsAj1fvNbay29ldnDjoNKtkM6RtvMNd6
	 XozHfN+hin5PV4/+TqcRtcyhjuMWQDbk2C6cUiBZLYqc71Lt2tpHSaxYyDYgIS63nWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tKOY2QoqTbNztb/eZoBlvj1Si/MfPAKk0WbGxuviquA=;
	b=f+6BeERphcpOcCQkFcwwd5IPxou8W3EbK4xqqYe6E7FKxqvYnJqXFKmJucjAAdnBK3il
	 7B5a/zYYn2bUSriSnnRLz95LB12oSAx0pPX7IqCa60IPdR2izTTb/t8rfJYwV5nIvN1C3
	 HpovaS56g6TeG6i/ySgHorRSpEbVz+LqHK0mip1gjQg2ufrnPchji2YGdadoy9CWORKHV
	 wy/xX99aItFUZ35EbThUgGyHI0GI41fqsrudvaXECwtqEsoBJDSkuZPHIiIYN0eNJD41T
	 e8zObt1oPTV+66ql6VJ0zA70pjDI/FglngxWkUhvM6KQM4M+7FZJS+50BYyEvPfQKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XTkHPgKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31DE606A326;
	Wed, 16 Dec 2026 15:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XTkHPgKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04BF31F00936;
	Wed, 16 Dec 2026 15:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433353;
	bh=tKOY2QoqTbNztb/eZoBlvj1Si/MfPAKk0WbGxuviquA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XTkHPgKtKZI5pnsMNMSp0WIRaBjJDR4vW6T7l6LGcow3ywfVkIUDoufTP/dbwBjgy
	 B+5UPgIZuXjDT8Znel1dryU/TEQPq1fha5ylH9GnqWUHA8/iXrn0XInpnhgqUjZvND
	 ouKOn1YHtWyFYuv/ZGM4ud6oIgrcoCOVJKWT50X8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0175/1124] iio: accel: adxl345: select IIO_BUFFER and IIO_KFIFO_BUF
Date: Wed, 16 Dec 2026 15:38:36 +0100
Message-ID: <20261216145346.941123419@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>

[ Upstream commit a107ee273c65414bfcf680b0bf1e9cf3c3365ce1 ]

Since the addition of FIFO watermark support, adxl345_core.c calls
devm_iio_kfifo_buffer_setup() and iio_push_to_buffers(), but the
ADXL345 Kconfig entry does not select IIO_BUFFER and IIO_KFIFO_BUF.
Building with CONFIG_ADXL345_I2C=y and CONFIG_IIO_BUFFER=n fails to
link:

  ld: drivers/iio/accel/adxl345_core.o: in function `adxl345_irq_handler':
  adxl345_core.c:(.text+0x145c): undefined reference to `iio_push_to_buffers'
  ld: drivers/iio/accel/adxl345_core.o: in function `adxl345_core_probe':
  adxl345_core.c:(.text+0x1db6): undefined reference to `devm_iio_kfifo_buffer_setup_ext'

Add the missing selects on the hidden ADXL345 core symbol, as done for
ADXL367, ADXL372 and ADXL380, so both the I2C and SPI front-ends are
covered.

Fixes: cf04212d1fe7 ("iio: accel: adxl345: add FIFO with watermark events")
Signed-off-by: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
Tested-by: Joshua Crofts <joshua.crofts1@gmail.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/accel/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/Kconfig b/drivers/iio/accel/Kconfig
index 7b5c1ce66e950..cbd297c94b9fb 100644
--- a/drivers/iio/accel/Kconfig
+++ b/drivers/iio/accel/Kconfig
@@ -63,6 +63,8 @@ config ADXL313_SPI
 
 config ADXL345
 	tristate
+	select IIO_BUFFER
+	select IIO_KFIFO_BUF
 
 config ADXL345_I2C
 	tristate "Analog Devices ADXL345 3-Axis Digital Accelerometer I2C Driver"
-- 
2.53.0



