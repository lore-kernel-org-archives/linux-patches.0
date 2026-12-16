Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441402;
	b=qyPlGPbBumG5CxUgAi5PPbl1+ScXkUa0iFlwIy8SrBflcjSxIPsi1p7gI1zWn+QVzyb0
	 TXNKSN8/S6+EN9dLAsZXxTB/YWIZwe0smdci8N5360XlDu5yhFrApFi6dxW8jnhN0GJ54
	 IGFF2KnUyM4cLhxi/gnw/dN8HjuYntpMLjsaCy8Ln5YSfMTlLVxIAob2+rSCm5Dx74QbS
	 0+Kr0j7sB/l1Lqzp1ds/j0ZKFdAeeAtmNNSPuPFumJJVL920cSh3+FBHP2eiiB5db1Aul
	 6/Z5VizC0j1JEpKv2Z6Cw8rbo4lFGmocJWrvGM6VvhJ5aGKAS/11A/nJt910l5hcqmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxQiwLC0txEonm/cbBJM4zxoL4Hhjnck0Ilo6NDclz0=;
	b=3secJhTNx8lsnsYJ/tsnzmmNy4avT/2n19DQCgQCtAwURBnzjHMTX0xTb9Hqbwsa2rpd
	 FSp25lhFGqeBHcJJEzpjLEfwf6vW7Ilc38/yGNuoEOnchYZ0HzkNQARguUhYJVAOFYBNR
	 3CcQNge0Mx4gP2JxpJ5u4CLyhHzcKwAUT/d8JF8OUWdl/pWUDD+tZK45xJ4X49dtdgzY3
	 bQfqAPzCmdD8ZvcU/NQMyyFWhXZxRDyK+bQje8GfcUER9qbTL+totI66tzIbSolFZZmhk
	 8NI6krvJ1JdC1mP+WKMHsW+TPY7CanQWel2uhCrTI9e25J5WWnkTZ77EiKm6B/B8RjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rN4kd/2O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D6A606A31D;
	Wed, 16 Dec 2026 17:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rN4kd/2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4224B1F01562;
	Wed, 16 Dec 2026 17:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441401;
	bh=GxQiwLC0txEonm/cbBJM4zxoL4Hhjnck0Ilo6NDclz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rN4kd/2ORmFoiGegtzjoEbfXiHlNwPa6viAppgGOXyGiRfPWPYlovdtDksks1mWMC
	 +OAfT6hbqDSLJZbGFUBnVR3meTreZ7tO6imoY8b79XODM3g/ihzCfxfzS8ZvSuj/cj
	 Grm6yQYFgbWM4GQY7Fd8XSOF+Zi8we54USr2zyLk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 411/747] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Wed, 16 Dec 2026 15:48:01 +0100
Message-ID: <20261216145317.120258107@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit 76a954d9a215edc64a394bfdf3aa5091f4438c6a upstream.

The XWAY temperature driver is selected by a boolean option under HWMON.
With HWMON=m the selected built-in object is not included by that
directory descent.

Require HWMON=y for this platform driver. This avoids advertising an
unbuilt sensor; it does not implement a loadable XWAY sensor.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/179634928168.74470.5781132422211450535@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1098,7 +1098,7 @@ config SENSORS_LTC4282
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.


