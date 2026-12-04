Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388571;
	b=eNgBAXPfd7rdXqxcNta9cetQ0N+dVmivJhixzlA+g6IamWLZwvzrtk4u4aa18UvfN+y6
	 CyNgu83c9Skqru85s9bSuSRXYZYtpnHFnvjMSReSX9tejjT9DXfsWTmWLPfsaTr3jVRvR
	 W6eyy24GM/IYFUXGbkxBIgcaUYIBNhgbqV/5GzpEuO+vJ865Wl6pOxNZ1wSx0YOIehxBZ
	 RBgyAdx/FOcLoI8SAsVg0vC4WNpbAJVoS5/6RXrCrZb3eQu90QC/IQrhZwIQR2x6flxue
	 yGYpSsIlBsJbo3CC9ahFWvnyi9EwfmM0/4vbu6woMlRqSkzx/TOe5/F1cC8CjTaA9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wjZlJIorPkAGo9fRl15F30FnPkEBA3huwNjU4D1KdhY=;
	b=Qk/8TWiwP2BtFkG++HBNWuTw7hp0/PgVYt+27eCkPGDHSM2okcg/xKHvU655w4M/ctfJ
	 mYoIovTtaTQxrBZzOdDpKMo8nYMPT84qyFP1s34HR7cIm33CnaaoNMA5ob60iWk16wYBP
	 yF33Du8jmDn+aBXVd9ARPD4ivrmrFMdvX7Un3bbXemTNlJzAWJQL/bfySDLCeJdwvmulo
	 rfuWTPlqwZ/UhjKA87uxInMkYVOk14xDKtaHSYh3IohwfIMDyrhV9xH1T8sANoFZIH0Lm
	 7df1QOvtmtnrhgzkI8QpIM5xWN3OaaxIwTR5Qnd3jKTezE1jHEBDFmClY8JssyaEivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hJ7vQvdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B78E606A322;
	Fri,  4 Dec 2026 12:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hJ7vQvdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32EB1F000CE;
	Fri,  4 Dec 2026 12:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388571;
	bh=wjZlJIorPkAGo9fRl15F30FnPkEBA3huwNjU4D1KdhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJ7vQvdg4FoKYuILO4zY6DxkmKvsyeJ36QaHFzTUI/CyzLC/PIMbOp1UDHwh0bai3
	 R42x6fRVq01QLn9EMzx71ZETpHvuz5YcXnKpeNs4WVjWKtCXJieCr26Xp0bP3qAJON
	 uCtpTd2hj8VG0t/CucLDYGkBL06fGGMR26JF5AI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikhil Gautam <nikhilgtr@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Matt Ranostay <matt@ranostay.sg>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0629/1059] iio: atlas-ezo: Fix humidity channel read support
Date: Fri,  4 Dec 2026 19:02:40 +0900
Message-ID: <20261204100700.386503720@linuxfoundation.org>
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

From: Nikhil Gautam <nikhilgtr@gmail.com>

commit 0cb3fc8987038a26ac0f581bfa26b16daf6ca6a7 upstream.

The atlas_ezo_read_raw() function rejects channels that are not of
type IIO_CONCENTRATION, preventing the relative humidity channel
from reading raw and scale values.

Remove the early channel type check to allow both concentration
and relative humidity channels to reach the mask-specific handling.

Fixes: dc3ebfcaa51f ("iio: chemical: atlas-ezo-sensor: add humidity sensor support")
Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Reviewed-by: Matt Ranostay <matt@ranostay.sg>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/chemical/atlas-ezo-sensor.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/drivers/iio/chemical/atlas-ezo-sensor.c
+++ b/drivers/iio/chemical/atlas-ezo-sensor.c
@@ -117,9 +117,6 @@ static int atlas_ezo_read_raw(struct iio
 	struct atlas_ezo_data *data = iio_priv(indio_dev);
 	struct i2c_client *client = data->client;
 
-	if (chan->type != IIO_CONCENTRATION)
-		return -EINVAL;
-
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW: {
 		int ret;


