Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383334;
	b=AezPsCuGUCA8DhNydQUc1dN7X2Qd9h6maa/Ryf//CpuETZONYaHEh9wUXSbZ/Jz1zJln
	 NCjNIUD/cTta1p6ZnssDi0pmp1dtGQsn2P0nQgVLgKNGhRhLjW+561THDMXrXl46vdYIs
	 26n78gHo/hKFPJ2J3CzVldheanjG7p3h8w3OI0qjpcjXkhj327PoiMaVTl/eyFYN9hZz8
	 7pQAHHXPB9L5mzsHDqKPa5VbPYv5sV9nt4PGZQYCpTntM0Ihl9A4+cYTjWGKW5XwxXRKy
	 rKCtJ5XF8TWTc2640pfeLe4OSVG+F3y9iylIWNe2hH7isIKer8ew1TGvYo2Py6M+2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PXluHkS208zB2NcYhp2n0/0dP2DwjTrRgd0qh66NE2g=;
	b=oOE9bISWIyrUcd2NM6hzj0XMjffpz/kx9avw17Fw/DTo+9qYvfpQFOO2Ox0SRDAot1/U
	 7O2LUH/1jwdhhbQfrRAOel7tQUgvSMUR28AUDrm1FiUHUQIDfo616PURtfA2imaib4ZdW
	 s8WnNwmKRcX+5Re6hEqhjXo5We27x+hqa6vxpuqeLorVyVEYEgD7gxoHYJEyVL0XmAo1f
	 bgKYyHATSeFlNxN6Eg76pGLt84IVTaBhIWqKPWZLbe9SFy0Vo61J2TVjHkF7nH7wrfiT/
	 ncBiIwCXrF1S4UgDe3tjIZF7u5z/G7p1KLjI0vUOX37DkJku8zFH5U8YmzMBgDVa8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2WocP4+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D28606A32C;
	Fri,  4 Dec 2026 11:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2WocP4+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DA71F000CE;
	Fri,  4 Dec 2026 11:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383334;
	bh=PXluHkS208zB2NcYhp2n0/0dP2DwjTrRgd0qh66NE2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2WocP4+7ykrEuUVPhS6MRodgKEKvWQLQZk0Kfu7JsQyhRWAHvUrm37bRuHhaFRF1r
	 itHW7pBfm5E/1MoIqqFjLpJcnL2R2CIF1v5Ewwz+tlcFRVWANbtTWHWvKHu0I5cd82
	 vLkTzfb5gkzosupNFfQhUGOnQ6ieA+jgT+ge2+NY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 130/555] iio: proximity: hx9023s: Allocate trigger before requesting IRQ
Date: Fri,  4 Dec 2026 19:02:53 +0900
Message-ID: <20261204100612.738115427@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit bfa3b177d839bb303d0187335115b572a2644920 ]

An IRQ handler that already read trigger_enabled can poll data->trig
after buffer disable. Detaching the virtual IRQ does not join this
physical IRQ, and trigger deselection can drop the consumer reference.
Devres may then free the trigger before joining the handler.

Allocate the trigger before requesting the IRQ so devres joins the
handler before dropping the allocation reference.

This issue was identified as part of our ongoing research while
reviewing kernel code.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
[ sashal: Kept this tree's existing dev_err_probe() error return on IRQ request failure instead of upstream's plain return ret, while moving the IRQ request after trigger allocation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/proximity/hx9023s.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index e780373af2d6e..b0905cfc06d2d 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -1053,14 +1053,6 @@ static int hx9023s_probe(struct i2c_client *client)
 		return dev_err_probe(dev, ret, "regcache sync failed\n");
 
 	if (client->irq) {
-		ret = devm_request_threaded_irq(dev, client->irq,
-						hx9023s_irq_handler,
-						hx9023s_irq_thread_handler,
-						IRQF_ONESHOT,
-						"hx9023s_event", indio_dev);
-		if (ret)
-			return dev_err_probe(dev, ret, "irq request failed\n");
-
 		data->trig = devm_iio_trigger_alloc(dev, "%s-dev%d",
 						    indio_dev->name,
 						    iio_device_id(indio_dev));
@@ -1071,6 +1063,14 @@ static int hx9023s_probe(struct i2c_client *client)
 		data->trig->ops = &hx9023s_trigger_ops;
 		iio_trigger_set_drvdata(data->trig, indio_dev);
 
+		ret = devm_request_threaded_irq(dev, client->irq,
+						hx9023s_irq_handler,
+						hx9023s_irq_thread_handler,
+						IRQF_ONESHOT,
+						"hx9023s_event", indio_dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "irq request failed\n");
+
 		ret = devm_iio_trigger_register(dev, data->trig);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0



