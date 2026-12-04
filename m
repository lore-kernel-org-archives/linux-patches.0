Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381716;
	b=L/7BMehPgLOjlzbrGt1mNEirWcFimQtVhB74QqPhpGFdrgKD2d/Mst/LkVdDH2jF4CdN
	 yM9DPK2fv72mGC6YRjJjHCpj15OKR8H6X9Q7YB9tkNSQmDNDT+G/7lv0pBadbXipVP+m7
	 DQTB//KNgN5x6+CZ0Z+QKknXy3uWOZ3K/5JbjoI/fOBkPUljxibN9YouF2FaiaVo9jijJ
	 BujrOX8xpctoUwUyFH229onOJudQC4hmslxutDixsac9d14T/7AspTerj2LUJEMFx9Zum
	 a0oztE+XpYF7/k3Q/t/+gzDC+osbquF+Ab1uriLi2E25PADapUotRkVe6n9C+3WLMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cwBkn7P9l7Y6KuAZP5BY+2SQIPYFMxwUohQ0Wg2x5s=;
	b=zQMs9KlKnCMpYtz9Ij/jikOCWY0T03mwAKkPamJoA5Hcf7eIx6K1MkAKwFiJ7jF7yMPS
	 MnHBt4caQhSIDifh5yJBRHcDSt9He+fXnJdlsM0rFVtjL2KGsqkTz1GEhHMXjHnngHY3E
	 6ReDZFKiNDYxt1bjlWR5VTcSCVatFecGM3mOxfzEiXQ718ldVDQxsviaLj5UTuEHJkJu4
	 /BVcRra7FlspWGZCiiHpNWdyxiOfumZZ+QAFvEE/pXPB61xHXNGcSLJDzpnYrC+nxISMx
	 g3/wVxKXljOv6t5TLQLzaB9lvtwECYMVLqqSWGi34v73imKzS5fo668Noww7A8kabJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGpQxwIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9829606A322;
	Fri,  4 Dec 2026 10:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGpQxwIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AC91F000C2;
	Fri,  4 Dec 2026 10:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381716;
	bh=8cwBkn7P9l7Y6KuAZP5BY+2SQIPYFMxwUohQ0Wg2x5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bGpQxwInCdG7UONGwWLNkm7B0mz5PRvkw2DHOZamkKrtbIG3i3SYbEme6N2AoKu7l
	 9XVnf21D75xKzrv0vmpRQyDtesDlIVEvXtUjAO5BnL/5obt6Iwj9t/Xq1nlLLHhV+U
	 /MuXXbHbC8OrkQ83F4Tmp1sCfLAslpm1VtNVM6Vg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 101/703] iio: proximity: hx9023s: Allocate trigger before requesting IRQ
Date: Fri,  4 Dec 2026 19:00:00 +0900
Message-ID: <20261204100630.469089590@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/proximity/hx9023s.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 8488b9a751f2c..1fba29265bfd5 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -1131,14 +1131,6 @@ static int hx9023s_probe(struct i2c_client *client)
 		return dev_err_probe(dev, ret, "reg config failed\n");
 
 	if (client->irq) {
-		ret = devm_request_threaded_irq(dev, client->irq,
-						hx9023s_irq_handler,
-						hx9023s_irq_thread_handler,
-						IRQF_ONESHOT,
-						"hx9023s_event", indio_dev);
-		if (ret)
-			return ret;
-
 		data->trig = devm_iio_trigger_alloc(dev, "%s-dev%d",
 						    indio_dev->name,
 						    iio_device_id(indio_dev));
@@ -1148,6 +1140,14 @@ static int hx9023s_probe(struct i2c_client *client)
 		data->trig->ops = &hx9023s_trigger_ops;
 		iio_trigger_set_drvdata(data->trig, indio_dev);
 
+		ret = devm_request_threaded_irq(dev, client->irq,
+						hx9023s_irq_handler,
+						hx9023s_irq_thread_handler,
+						IRQF_ONESHOT,
+						"hx9023s_event", indio_dev);
+		if (ret)
+			return ret;
+
 		ret = devm_iio_trigger_register(dev, data->trig);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0



