Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440805;
	b=QcIWivqrDmdj1owpT46F9MC9yuInFED2yuCB0rVNzSoTOuhZOia35hIZvlW5dE94/gu3
	 KQL3tXFdO8DI0mPW0kx3xWTu8LLEoO0QqFqvOdclj9InAzReCtqK2uhKi9AHKcFDK9tQg
	 UEnAVK/v0JhGJEeqfpN3aiHxevjfXx7QAqQDsalUj0XTNYSjEQNxN6lWCIl5iZtpv9PPa
	 TwNnTQ9rqIDE3jj08ElVgjxMambIEQwOnFqwmuGYsUyDvfaHv/8/tPfdpQcY5TAwh3mRs
	 jIHlcZXTgnSfuZDc9E7PcwZc7EqDMkQB1jMTzFpweGJ662T+2qC0UUSrGKRvr4jMPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hngc/m+fdyCpowbpM0fSoF+jZ8WL1spaiuw+X6OFfug=;
	b=WnxdxOWivbExXdh0zOQo9C4OrMTWTeqnPCSBKcWp3TqBuc+dU2PkrEHtVG/8DNkd3LIE
	 AGso1g6DNBd9czz0a5buf2g0zTbbiiJnnkGe+qIJJzdtKLbJ15LXZKNDI0s3qoOgzFuc1
	 lE6bdDUZ0kTtWAmVK4jmSC+IBEY8eHxFKj2a4ButjOb9gM/H7XorKjeJ6kEyMeXJF7ju1
	 Vs13v7uxhSn+Qcoy6eO/HEQ60/5R86N5nMMYnFWZeTuku7eeknzADsNtaJBh02xsn2ItN
	 jHbtyRDGSsrzl43fLwW11jKC0hXhvBPF7bETatKkrSrfJkeP1IPc6oOqKjo0kJ4E+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJzdK980;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8935D606A31D;
	Wed, 16 Dec 2026 17:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJzdK980
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6981F00936;
	Wed, 16 Dec 2026 17:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440805;
	bh=hngc/m+fdyCpowbpM0fSoF+jZ8WL1spaiuw+X6OFfug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uJzdK980fsF07qfOnYn4ZmF7wflP1wOWtVyDWBsODs++vn5qB69uryUgVr4MNZKU8
	 jtBYBkoJkPbJ1FS83iT8TcSXsNBHVb/6uW3Vlwg0vtX49QGWrwejwXlWba8EqelhBi
	 ZpCcfeFbLi+I24Rg9FdJXwPui093BuhJuVoJ78R4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 199/747] iio: adc: mcp3564: reject devices without match data
Date: Wed, 16 Dec 2026 15:44:29 +0100
Message-ID: <20261216145311.152643633@linuxfoundation.org>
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
index a68f1cd6883e8..dc989543607ba 100644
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



