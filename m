Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437987;
	b=32/5BbK8aDPPX6VW+pHzUE5AtLHEWKLejZ6a88+ieu/BuRL82bsW/q+qsIg19uNtS+zI
	 IfhsPeeUtxdTz9uWHf/qjbZN047ulEAij/IWslJ7WuXOgQBEPZZ9mPVO5AXyWE4qknb2C
	 ARyTZ691PGVAq+rgg4zSYPXcqjjCqMgTAR/Pm5lfzOYt9p0SPyk9dozar6eyeQkBEP2Xu
	 2+jur/tU81VXDDRwGsGB2UMEGBMGauRi7PYcJhETsE0q2bvcE4uvFe8kBI4xrOEZB04iy
	 uYrmKohz86w7EEkAMDbT5aJiSYAz0keNjOfc1+RMt4lEMas68wHBtMTRJKLGRlor+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PX5grEW+9jOVcuYqQDsiQS7vpSXdK4c9qAuqk1YRuog=;
	b=uVcZ5bVdGPYb0RdcNG3138k4SI0AVZaGREFJogxdQiPCGTCeMgxdahyNQKmai65fXtkG
	 Q5FVDsud81M4gf0pBoRCGUp6TZYTrESABQPyWinzZndGXLeAQ6QpSgpyRxtOVWteI7vFD
	 flr2y2K3SD4XDFXqajJeEty10WE4Ghx87mM0uigCN+Z9h2pSuXh348BtLtY/DDAcRvL5R
	 tzKB9o7/lzcNp3xuyqq1mNiexuKCjWyEfypCT2JSphwinWkXYva94ATgf+ODevrf3PL71
	 nWTkOhOvswLOq+pdrjvhjX/easNlj/jMXDHaD0yjDMUphB3OIo/7WPgg6KNOtV607Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bqE+RL0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A77B606A322;
	Wed, 16 Dec 2026 16:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bqE+RL0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304511F00936;
	Wed, 16 Dec 2026 16:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437986;
	bh=PX5grEW+9jOVcuYqQDsiQS7vpSXdK4c9qAuqk1YRuog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bqE+RL0vk1zaNZyRZvNsu7rzY/6OITuAFhgvgOuPC9nYcqAsJNPpp0zDeCNgnqVSB
	 RgybuFg61h8j1P2j36i/D8DjpZQN3FoYK58WL81KOrQcqRN+5/K+3YSCQAoh+zRcbI
	 qer9vMjJhCaZejjkVTrFsx3x5Xpzd/ILIyZXId+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 180/986] iio: accel: adxl345: select IIO_BUFFER and IIO_KFIFO_BUF
Date: Wed, 16 Dec 2026 15:40:39 +0100
Message-ID: <20261216145333.832588094@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 0f61caf129bc1..a0cb146ac25a2 100644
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



