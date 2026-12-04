Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388981;
	b=T65ETZSBaJggJ+Cm/mscgxzIQDq3FmXq6slBLsBZWZ9YtlWzfGVXKP23iCZ3Qgpx5GVO
	 xBZEQFuyKHtXilarDfNbKpm94nHKjMXmRBjCCwGV3gOOT/nDcJJnNjLsAkFSHJoGHPpHP
	 Xy9urAxC3wJuA32aX83zvcuS/iQVt5TPafHTJNlTpVniWq/0JMrhfToe0+E927N3q46nt
	 WLbPUKKHjk3D1LgaUxohUa+a9UB/ewCP7aZUv7AuINZWWvJbO1jjMv1H+ON93LOCbnEb2
	 sIHJDa84VXxmSVr/2qnNmsO90sRJPyuHPdXsdRilWlXkdIfbYE/HOs+5NHp3TP8740g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CgtpY3QD518PHvsxd42yDMhTYhwByNcwR6xRHgTrgyg=;
	b=y84dZW9mB81fx65+GDQ3Oa/SCimFaCA4qOIyHphsV3EUD5IAGRUF71Km79sOq2sCy221
	 a7Dgm24jJEMOEvI8WfSvxex2MH+ueYhJMfcZStN1CSbKjSXsFypWokeINn67Q6CBrkRNH
	 dVrJ7WBRd9l+AtwhQ4q+WUVB+2W54/2+pEA3CfXYiobNfHdnKTi/D9n5xmS672Cnu9Krg
	 xuBYJrRDmqy9GZucJRD20TVm9cO1p7T0R/yC0iC908ITD75nrWvf6s7FPc2D2gYqqTyAL
	 lcpnkcBf/9L0tW7m4mxJNfYX3BZyHfeBt/4BH60r4h6XRVut+p/z+hwUDmsagTCtsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8fGlxZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDCB606A32C;
	Fri,  4 Dec 2026 12:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8fGlxZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7F01F0092C;
	Fri,  4 Dec 2026 12:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388980;
	bh=CgtpY3QD518PHvsxd42yDMhTYhwByNcwR6xRHgTrgyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8fGlxZrS3Jlc/fmFj9I3QWIKttE1iQkhE/+se7OyY8clhp1QJJ55Dcel+W0YUSJe
	 BvjoutMbbRxJYfFxLvrY6QS/MK6dBjMf6UISxkPQ3xjXs44P1Cae11U+EasKrdAMvy
	 KVF1OXs8/2s7TAJqe5TC7vC5Ld6wFI0U0Js9QQIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Ni <nichen@iscas.ac.cn>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0822/1059] HID: hid-sensor-custom: Convert comma to semicolon
Date: Fri,  4 Dec 2026 19:05:53 +0900
Message-ID: <20261204100705.317603772@linuxfoundation.org>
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

From: Chen Ni <nichen@iscas.ac.cn>

[ Upstream commit d11cfda966c18d8bf4f0e3f6d82a09c0771c955a ]

Replace a comma between expression statements by a semicolon.

Signed-off-by: Chen Ni <nichen@iscas.ac.cn>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Stable-dep-of: ac6c19392c79 ("HID: sensor: custom: Fix state lifetime during removal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-sensor-custom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
index 63720d51f3bfa..ec8948f5d4144 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -740,7 +740,7 @@ static int hid_sensor_custom_dev_if_add(struct hid_sensor_custom *sensor_inst)
 
 	sensor_inst->custom_dev.minor = MISC_DYNAMIC_MINOR;
 	sensor_inst->custom_dev.name = dev_name(&sensor_inst->pdev->dev);
-	sensor_inst->custom_dev.fops = &hid_sensor_custom_fops,
+	sensor_inst->custom_dev.fops = &hid_sensor_custom_fops;
 	ret = misc_register(&sensor_inst->custom_dev);
 	if (ret) {
 		kfifo_free(&sensor_inst->data_fifo);
-- 
2.53.0



