Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442774;
	b=vC/0TguX3CC4WXLy2mnzyjcIC+anTrI20rpGOnKUxWgxM8fc/DOP8wVk93ndPllyMhGT
	 9/xn4p6Y+HU7p3FO/nZAGUbj5LlysIYgVDG1WNQ1Rjs5PT0am4vtTN2IMgOv/zj8I9GdA
	 tWv+6B4v1/pmMtOsUUHbX+rcQp6fTD5uBVStsYK/hi6aOi3qzqwoJU2b9eUKKM7yss3fh
	 FsT1KSsdqc/GMScj8xaLpFAKVDFqdvOuk/QX0gpOpkXn2pIGUUofgy1UzCCYhJ9epDEf5
	 P/bryBvQyePKDKqBoGnz9ZHn7f0MYzwys49T808VHrnpMWzM4bhOCrawBtXrvKcaM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d2tZwNqoVF6haZ5BrIQZvCbwU3cJGbRjLLS2wKYpR84=;
	b=H3d9f3P3o3xUF0vo2ajOhq4wFI7U1GwO5ECkWjUV4XtKyyzC2RtDKAnOB2J1DTguX8vu
	 /uV4WrnUWASQUqvpExTysmk8+uVe//N2fUNOqhibeuJbX7KgZgQpJkveti1dmUjUt8p22
	 e8Fene6SgF6gqkr0Wj8KA7jY3eEvVsOWhldw/DuLUuVNCWS4rKa8FPQafkar1aEgtzOew
	 rFibi5DWv9qO8mzkd92sKKNmVSrPFLitleIDeH42vBANxAjz5bJbmpNTS4u1WOOHdwN+O
	 vy4qrDMoxDhuE6OVDgHd9Q47u+idr7YUUMJMxq5NlQNEfZDr7oUuh2G8Dg2v9ucTddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zh4RxKJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32316606A31D;
	Wed, 16 Dec 2026 17:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zh4RxKJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8292B1F01562;
	Wed, 16 Dec 2026 17:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442774;
	bh=d2tZwNqoVF6haZ5BrIQZvCbwU3cJGbRjLLS2wKYpR84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zh4RxKJXJbnI1HrlDpa19ktDddfXiCqfNJGIKwwfpdkEBRkfAyANbLsOiWBYKDl1E
	 4uVriy5C8iz5823KpF+5J18vFNW0JtJpZNIbQVlrs6qusq8T3V00LzYMRGItBcRz/i
	 TeucnO0quDVCsNdlivHfwJMo4mXNYoMVvWMoqbiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 119/631] i2c: sh_mobile: Disable runtime PM on probe failure
Date: Wed, 16 Dec 2026 15:44:55 +0100
Message-ID: <20261216145257.234532259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit e8cd356c55387d0713f613c906e535fe7fcdda5e ]

sh_mobile_i2c_probe() calls pm_runtime_enable() before the hardware
setup and before i2c_add_numbered_adapter(). Both can fail, for example
the setup returns -EINVAL when the timing can't be met. These error paths
return without pm_runtime_disable(). This leaves runtime PM enabled
after the failed probe. If the device is probed again,
pm_runtime_enable() warns that it is unbalanced.

Call pm_runtime_disable() on both error paths, as remove() does.

Found with a static analysis tool and checked by hand.

Fixes: f1a3b994f9df ("i2c: Runtime PM for SuperH Mobile I2C")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 5adbe62cf6212..855e517b1a6d1 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -916,8 +916,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -944,6 +946,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 
-- 
2.53.0



