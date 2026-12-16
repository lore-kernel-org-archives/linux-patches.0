Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438125;
	b=1JDe9mS3atzluGrnUxLw2Gmdk606WOmNSxS+5wddKxszlSRN2o0AGEJmGnxSVUTKEGrs
	 wV/T3jtH9YnDbAzaQbjO41q16GFC8tOOlonTDXmZ5SjBT+QE8O/80HsixczDc5KeqRki0
	 bculczIRXFTJJLVaw/SlccFI5SAz1VVOqZEVTGqn+YQnfDcPQMa2STglduF5E5qppNiyt
	 A0CdkZubtLJmv0yaYzNFAB5JPGN0frPSjBX/22rSeXXz/HrO9MEsmc3z1TMuvwvbvkTF9
	 x0WoxZR0bCbLO7huHR73nwuk9A0e8v0KRPpfWc3e5RFgamXK5EC5bhPFBAuFl3Dp/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5iMQu1h3go88CopeiCW3HlxsOjd6YHEPtg9AIpFm7wU=;
	b=CXJuO8hhKHNX1DVFx0wYQKgubhsaRA86R/gKycPt4JHqApFXksdd21KwbuOxr/NtrYGW
	 SXgfstVYRGVHXJjd6WRANxKFwkC+Y2xxsZEG4mXZg4Uth955dTRMEnPHo8SWbd6MWlcOp
	 FCFEaEx6tp+3HXlggoi8ai+R3+4eC7EntzHe6uSmc1Cjqyv4twtcYrA7G6s9G/8p84032
	 pzo5Ins6gw2ZV4T/BsqQ3tJuct+8/LqOVVW5Ag1mv4roSPvUB9s1twf4cYmcTNUff3lwb
	 ppdZoPd9O1ZiueaLokcSvQn4g79fse5x58XSrQgIP3DNcOTPshoPQMiXFvfAfrZpWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjPXKVhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E6B606A31D;
	Wed, 16 Dec 2026 16:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjPXKVhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83E31F01562;
	Wed, 16 Dec 2026 16:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438125;
	bh=5iMQu1h3go88CopeiCW3HlxsOjd6YHEPtg9AIpFm7wU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mjPXKVhP3XeAVV5twLdBwMgEvEhWgqkB4Cb5Dp8lFD8k8WR702++WNMP3R+Q2AUqz
	 LvvGZNLM+HtNgV29BI2HvL7hRwxwM23R/14II9aS9/f50QQ6ET3Bg1w64WaMqlI6Jc
	 gQXMQQskIAdQ1SSfo76Yl7nnL7ysJbKi9SRjbA60=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 183/986] iio: adc: mcp3564: reject devices without match data
Date: Wed, 16 Dec 2026 15:40:42 +0100
Message-ID: <20261216145333.899414308@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit 1e50a03490120f1978c323741013457bc5c4582c ]

When the chip can't be identified from its ID registers, the driver
falls back to spi_get_device_match_data() and dereferences the result
unconditionally. That returns NULL for a device bound through
driver_override whose name isn't in the id table, causing an oops.

Return -ENODATA in that case.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/adc/mcp3564.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index cd679ff10a97c..3af39124d35e2 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -1204,6 +1204,9 @@ static int mcp3564_config(struct iio_dev *indio_dev, bool *use_internal_vref_att
 		 * try using fallback compatible in device tree to deal with some newer part number.
 		 */
 		adc->chip_info = spi_get_device_match_data(adc->spi);
+		if (!adc->chip_info)
+			return -ENODATA;
+
 		adc->have_vref = adc->chip_info->have_vref;
 	} else {
 		adc->chip_info = &mcp3564_chip_infos_tbl[ids];
-- 
2.53.0



