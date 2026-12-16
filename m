Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436978;
	b=Ff5+yxFi0ydyem4JGUDV0tqVHU526t6nMn9FEutEHLIW+HFYYF9rmGzgQXkqXD7Q12jk
	 QG8TBYv1Tvsyud7n5oZYfYp4mfm+EQKE1WSqJND15wzgLjOALxCPurSYuvU75fMsSkhwQ
	 XhnS1+YS0uVR+t4OEgJrAqJiwxvdAoeWdRdWj3l6XpXav054Q47WCcx7Mhn/F6PQ5uhCT
	 9Qgjezk0k2fxVz+Z1xlibe305yA7UkYzkVnocp9tPQn0SVwYyBPSR482LQM747QFU6ll7
	 fqWPHHAu5Ie97vbg6KkRcfew3Q+Rt91SYsYhi/a49ZZiA3GikzTHeZxigzBqbJyVW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kj40mxRZzcgTAcSua3/CRjIvyWh/n9NDEZ21yWldqGI=;
	b=BshaOrfLhd/6OU/+MMGfAUTg3ambtvUiy21nVD0+9G31dPX3sJ21/K26+wCzJleFsmKO
	 BSOTY2stR4NY/72hPw7fWu75vJq3j1NBsJblw02L15CiVvTuz0++w7kb9qsEhQ6n8H5f9
	 s3Zl84REl2ZNiwF3paLwZ2KMWDf43TfSZsFjoKpNyYar3XASpMRmbTqHld9R7NlxPMmvq
	 qwfLlX+vjjcAy5JOTY2Q42UFuPwOitTjcZRZ2igKnbiYGf35/LBA4numqsSiYybYDl0jA
	 FORb84csbsp0tpNYNREtotjkI3l9ocF+INdUaabiB/5FUEZOitQh2aH9VE3AGdEG6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2GkimjMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77921606A6A8;
	Wed, 16 Dec 2026 16:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2GkimjMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFA01F01567;
	Wed, 16 Dec 2026 16:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436978;
	bh=Kj40mxRZzcgTAcSua3/CRjIvyWh/n9NDEZ21yWldqGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2GkimjMxx0tjhBVbZ0Lf3VmolltLtGcggLxoDGkZ2KoP1JUvlrA/0mclelFe+lQX3
	 M920F8w5NVssMAMtDtkISL/SkIUlafW12eCOr/Qq9Oy890shV0mabWaiRKoJbWEDDA
	 PpYR7cboQs95YYHFtfxGv8Y4491xD7BlS27+nz1Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 126/986] i2c: sh_mobile: Disable runtime PM on probe failure
Date: Wed, 16 Dec 2026 15:39:45 +0100
Message-ID: <20261216145332.620991826@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index dae8967f87490..55ade8666bc28 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -911,8 +911,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -939,6 +941,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 
-- 
2.53.0



