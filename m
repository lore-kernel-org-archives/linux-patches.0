Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381862;
	b=Gs+BzsnnFboNPkyfH1iMtSJXLdT9UAFdqmBWk/wxbYjEMk3Oab9k1bnfwLemdyoXIPrQ
	 HBU1Z6bkaqAy2b8KTY6oVeGxzK2Zeyqh0NMvHNK516vVdQGiEVRUtnuwg3LG7PO0KQ1D8
	 o5eqj3/VVLsuibis18p0VtrLwYC3GN5h0hlVfmjhmAw75LM76yxVsPCwHG4YF24brgYLX
	 O5/q0elAZOZP8rphIcBjJkZKX1Ju0qpmjUsURUbTR4ZkNkcrHDaLHz4F1HZd2Dzs4+BIp
	 W9JqSoxyc9l9ZlMvEx/T5zw5LpU7dZH0SHeJqDSotXVe6P14z5Z1EUjBfb/qSSsqv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B5UkqJLKa2qL/CXYvgO1d0WgYL93f28ykxJf4YBhRjc=;
	b=0XJr++uSnvYhFgYF4c7GObT6HhFVXg8cIiQ3AuRmzd3vlEUm6NeurF/mu1S1aSG5rRJX
	 Hiq98ygv5AVcd3ykv2kjiElmXzLKRnoaTaZAvcbiVMRYJYeR/PHj+8ZRkhWmFlghN0iP3
	 FVeMByY5LvH1KZNs26C4NZJp8M2yIK7HYIXD6TXOUVEkIDQnjMocPYCzuqjU1X1InKm5b
	 FN7Uom/EmjbPK+kB4FpAKM2xFDlpxntK+ijCXnYI/d2jLH7I5LEXmmhe3SzsN5ANMKZCN
	 kumETKdteWNpslElkcCXtUpn1nxl9gDZqy+UP1ZRZxgGVizCrXQPVP126e92HE6kBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoBjfUk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A043D606A333;
	Fri,  4 Dec 2026 10:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoBjfUk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143731F00934;
	Fri,  4 Dec 2026 10:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381862;
	bh=B5UkqJLKa2qL/CXYvgO1d0WgYL93f28ykxJf4YBhRjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoBjfUk+sJoPdK49It2azck87XsCfqHyiwbCIFUkppQuh6nOfcXAzZdGy/waSp5wN
	 YOXtokN5FsqF37qTgHnM/z0jW3zmRZMdmCbrLQbDztbR7QA1hmyBEU7XcKSR60svSm
	 i0Z8ABSB2IWWAUqs2+bHsPvVkNSmNfHtTnyNpA0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tim Zimmermann <tim@linux4.de>,
	Even Xu <even.xu@intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 206/703] hid: intel-thc-hid: Select SGL_ALLOC
Date: Fri,  4 Dec 2026 19:01:45 +0900
Message-ID: <20261204100633.330535309@linuxfoundation.org>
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

From: Tim Zimmermann <tim@linux4.de>

[ Upstream commit dd76788f9ec4f33f0f43838cac1304265d944328 ]

intel-thc-dma.c uses sgl_alloc() resulting in a build failure
if CONFIG_SGL_ALLOC is not enabled

Signed-off-by: Tim Zimmermann <tim@linux4.de>
Reviewed-by: Even Xu <even.xu@intel.com>
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
Stable-dep-of: 914d46521de1 ("HID: Intel-thc-hid: Fix REGMAP dependency")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/intel-thc-hid/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hid/Kconfig
index 0351d11376072..9d74e53b8c62b 100644
--- a/drivers/hid/intel-thc-hid/Kconfig
+++ b/drivers/hid/intel-thc-hid/Kconfig
@@ -7,6 +7,7 @@ menu "Intel THC HID Support"
 config INTEL_THC_HID
 	tristate "Intel Touch Host Controller"
 	depends on ACPI
+	select SGL_ALLOC
 	help
 	  THC (Touch Host Controller) is the name of the IP block in PCH that
 	  interfaces with Touch Devices (ex: touchscreen, touchpad etc.). It
-- 
2.53.0



