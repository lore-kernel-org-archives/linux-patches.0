Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869395;
	b=ZeG6qqMXCtNVtLs40zQGnF6+qCIINFTETEdnx4/VdoGiZj3H623Q122KrAYvprWme8HV
	 5IlW5BL+rSUW5ssM5uUGKQaSkyWf3wuJw+Cf50/6EBAxRLkb4ry4FNtMh/bac7ZaP40rj
	 IPSekQXNnXTsHyyoGocSVNHe3ubtP7qjGs7UkK4dxI51zPzWu0QXDNej9yaB3Gw2KHExU
	 9F3xICrsNVkEELrSr3uJGQ6VAmp5eVOMzQzp5ePlxdKd4NBi8726h7QsFnDQ3TWisoVeo
	 lnxBwBH113lHp5Ncj/czpd6KmepRC1yWfJwYgapR78kBhFwhsqd2Fh+SyFv/6W5dnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ucyq1xhUTUNoSjaIsw8Y+mXv8M3+HQujQHHGPPfRbXo=;
	b=O0R7J+rwh8fNtz3kN+32qG7kdEMGvlMDVZLWDkCEzIMP/LRR9Bm/Dv9our2NvAOiE02U
	 HBiNgyb7oEopq42LhQYEJt+vvQ++L7xmgfjdze5p+kz0WwCGWtnAKd1EWkx7x+dnceehL
	 LTBhwuj+YKQHazHnYt0ehlr1WZNgl+kFz8xtFW7qjo+yCyoWu5pLM74DGGPLX3X7PvGDO
	 ugbBoU1e2a/lAQiDIa8GkAGXcBFztoflAsrP60Uies5f6/ECCnIHE4BijV0J8tJMR/XkE
	 o9fSXyDgX0kcZeDsStWIPIadvAbjT3UXUfwC/et+JbD/e+JIH20A0QB1a6rxB/Z6REg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h5DXdGl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53348606A31A;
	Mon, 21 Dec 2026 16:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h5DXdGl3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB891F000D9;
	Mon, 21 Dec 2026 16:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869395;
	bh=Ucyq1xhUTUNoSjaIsw8Y+mXv8M3+HQujQHHGPPfRbXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h5DXdGl326UJjMNmX7UgSQRNR2xOKqDn+gPiIe9Z3YgZtYY2F5AOgKGb4kygmgDrF
	 8OUlBCJnGcnsneaJyJ5mivPLI6wPn6+DgjOHsAhdi+YPy0Q4CYzXiq/+4pV6vFyXUS
	 HpBFlQH6evIM43dGrRG5FZ0VGOQC5l6KnSvVT3Xs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 002/336] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Mon, 21 Dec 2026 16:49:03 +0100
Message-ID: <20261221155103.367206130@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update node
parsing (allow -supply properties)") refactored s2mps11 to let the
regulator core handle DT parsing, dropping rdata and of_regulator_match().
Because that refactoring is a large feature change unsuitable for stable
backporting, this is a minimal stable-only fix for 6.18.y.

In s2mps11_pmic_probe(), rdata is allocated with kcalloc() + __free(kfree)
and passed to s2mps11_pmic_dt_parse() -> of_regulator_match().
of_regulator_match() registers devm_of_regulator_put_matches(), which
stores the raw matches pointer (rdata) without copying the array. However,
__free(kfree) frees rdata as soon as s2mps11_pmic_probe() returns.

When devres_release_all() later runs -- on probe failure or device
unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
array and calls of_node_put() on stale pointers, causing a slab
use-after-free:

  BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0x107/0x130
  Read of size 8 at addr 000000006177a018 by task kworker/u4:1/16

  Call Trace:
   devm_of_regulator_put_matches+0x107/0x130
   devres_release_all+0x194/0x2b0
   device_unbind_cleanup+0x1a/0x240
   really_probe+0x4ac/0x720

  Allocated by task 16:
   __kmalloc_noprof+0x187/0x3e0
   s2mps11_pmic_probe+0x293/0xc20
   platform_probe+0xaf/0x160

  Freed by task 16:
   kfree+0xe7/0x3d0
   s2mps11_pmic_probe+0x666/0xc20
   platform_probe+0xaf/0x160

This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
("regulator: max20086: fix invalid memory access").

Fix this by allocating rdata with devm_kcalloc() instead of kcalloc() +
__free(kfree) and dropping the unused <linux/cleanup.h> include. Because
rdata is added to devres before of_regulator_match(), LIFO teardown
ensures devm_of_regulator_put_matches() runs before rdata is freed.

Reproduced and verified on 6.18.y under ARCH=um with CONFIG_KASAN=y on
both probe failure and normal device unbind paths.

Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regulator_match of_nodes")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Reviewed-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/regulator/s2mps11.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/s2mps11.c b/drivers/regulator/s2mps11.c
index 04ae9c6150bd5..831fee7eed860 100644
--- a/drivers/regulator/s2mps11.c
+++ b/drivers/regulator/s2mps11.c
@@ -4,7 +4,6 @@
 //              http://www.samsung.com
 
 #include <linux/bug.h>
-#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
 #include <linux/slab.h>
@@ -1205,6 +1204,7 @@ static const struct regulator_desc s2mpu05_regulators[] = {
 static int s2mps11_pmic_probe(struct platform_device *pdev)
 {
 	struct sec_pmic_dev *iodev = dev_get_drvdata(pdev->dev.parent);
+	struct of_regulator_match *rdata;
 	struct regulator_config config = { };
 	struct s2mps11_info *s2mps11;
 	unsigned int rdev_num = 0;
@@ -1259,8 +1259,7 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 	if (!s2mps11->ext_control_gpiod)
 		return -ENOMEM;
 
-	struct of_regulator_match *rdata __free(kfree) =
-		kcalloc(rdev_num, sizeof(*rdata), GFP_KERNEL);
+	rdata = devm_kcalloc(&pdev->dev, rdev_num, sizeof(*rdata), GFP_KERNEL);
 	if (!rdata)
 		return -ENOMEM;
 
-- 
2.53.0



