Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381865;
	b=PWVJp0+zwlot1G522ELjQWerOe4eCIqyWSXHxJJaM7ZiIhLpP3O/6l0ONtJPCCq+ws+p
	 PkIEEbX5BEf4WNm71mxSDji3YMi3eZY5YBUrldlAYJOH1JRXFHtfKSNiwU0e2hwBcKwv5
	 Vi5p/gsTyGw03BKzuxWfg55nr4YIpVVvMbUJr+56yvpXZMV6GvMuyD9F5NoWWickk8I28
	 WVkuhExO8aKZl9eMQhiw7cihecYosAghYBpZ18yZ0t93vgn6AY8LFPFwxbiO/zeein66h
	 uH+dDzfTK2td2hMNNk0F/+zEszpxPXtvyjJ6ptm3XEHs2UjoR2O0bOHGAS9o8qw+mIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvGHBwUSxO7yAQCgZoKae5dI4aFwtBB+qBwBdFZfa4o=;
	b=ymkJsxS0IpH5QRjJVEPjSPeEwymQETCdQY3TzntnBVcJJJkRKOCDeVQq4uBrRUzQ3xmg
	 OF7p4P+oBQo7VloCJzwBAIsrnhq2xemyy5oyAOxdJ9HfCHmBASDLkjPNZc6xCIfNzZZz8
	 w2DE5UBd2HExTAtBPDDlm7WFhs27/niVb16Ceiy1ytxzFEciCJuuY3nn5noGmkkPgAx1L
	 iFZSgKNVyGzpcbcrC2UUNVuYt+cPkyUVLYLWZaDLhE3KgztQcWAVWz8g3XCVT1meyKUsL
	 9DyImbg0MVMugfDbQOBSlBBZ0ChC/nyhEnCFP9n9lIxh5vZ6durfsHuq1G2wQ9ANlJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETnFoUfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E610B606A32C;
	Fri,  4 Dec 2026 10:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETnFoUfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3AC1F00936;
	Fri,  4 Dec 2026 10:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381864;
	bh=AvGHBwUSxO7yAQCgZoKae5dI4aFwtBB+qBwBdFZfa4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ETnFoUfPT7hbLXE6+AMYmC/oqSFDeZhW/r2duVX3p7KSM4U3kklch2wHHw6mea9WB
	 RDM/KDb3Bsc/cBV4kmK9vrdN8kwGh0jYxjtyzrcRnPNmO3JLFtCntRSPtp7hgBJeBd
	 qKj4C43Xdq0iuvzpA+nU7026Zbb0qpHlTNw8ePnc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Krause <minipli@grsecurity.net>,
	Even Xu <even.xu@intel.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 207/703] HID: Intel-thc-hid: Fix REGMAP dependency
Date: Fri,  4 Dec 2026 19:01:46 +0900
Message-ID: <20261204100633.356105301@linuxfoundation.org>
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

From: Mathias Krause <minipli@grsecurity.net>

[ Upstream commit 914d46521de1bdd999fb4c6263172c13b2164218 ]

intel-thc-{dev,dma}.c make use of the regmap API and related data
structures, breaking the build if CONFIG_REGMAP isn't set.

Fix that by forcibly enabling REGMAP when this driver gets build.

Fixes: 1b2d05384c29 ("HID: intel-thc-hid: Add basic THC driver skeleton")
Signed-off-by: Mathias Krause <minipli@grsecurity.net>
Reviewed-by: Even Xu <even.xu@intel.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/intel-thc-hid/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hid/Kconfig
index 9d74e53b8c62b..57a1e51cb512e 100644
--- a/drivers/hid/intel-thc-hid/Kconfig
+++ b/drivers/hid/intel-thc-hid/Kconfig
@@ -8,6 +8,7 @@ config INTEL_THC_HID
 	tristate "Intel Touch Host Controller"
 	depends on ACPI
 	select SGL_ALLOC
+	select REGMAP
 	help
 	  THC (Touch Host Controller) is the name of the IP block in PCH that
 	  interfaces with Touch Devices (ex: touchscreen, touchpad etc.). It
-- 
2.53.0



