Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388569;
	b=Xoc3QUrDkL/eoGGl28jzfCerg5kMYrMSnC9P4UIJXAU4ClpdqBUqMX74Dj6rvppawsWd
	 uHm57Aq9hSLD2jVLw/qffLdiswlnAgek69PPWDe7CHWrcT8nNLP3wOdf+Xj58gSObWU63
	 nZFeU8QpaOVWGwmWQCRPN5zr3iBG+aFnFdVGhHjTxoB1NYMN85huAsaBtbjWxQsDpgPsD
	 FP/GSgdaNZUQC0Rj6Ej9ez+y/6ZpiV6GhPSTbEaocgggvErdKX1YU1wftmjGvo9ZkxCp5
	 dAPD3u70+mY9vz+kL2HXOpaeywyFwh6sBssb9xH9QDJ6qpF4PLp7pWi/FErn4EjLyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdr33hARDfQU05zu2dcOsFTZfhUy93hDZOM2ffOKZfg=;
	b=ZM0PZkI1eF9uzzveLFYA41jIcWi9kCd3odQpvBHs0PBUwFpqMVN/O1aw94J+/3LE+PQW
	 X8of8QIdLcDptX2ng41QAzOmwUw+Frhc76XKoHKk1OqA69nG0sa/TEPweWjX0VSZajAVO
	 8MntG1IPDXu0ov78+fuDFwT4o5nZt6f2quMCqu7sADDQCGUTuTL2DWZhTQHpo1SErF70c
	 4OJMkVJkIeqQn6Kn+jkCdkNaHcpRaaS5il3kbmK1FipwV4OMqNueLguvJlIX0Ab8EkM/0
	 AULgt/+HlL4CfhE5jqTtyATLkm0llAGjuXjkR9Voj7VEsVUyRVooRQz1zZOgDlPRGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKYMukU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F077E606A32C;
	Fri,  4 Dec 2026 12:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKYMukU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0E91F000C2;
	Fri,  4 Dec 2026 12:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388568;
	bh=rdr33hARDfQU05zu2dcOsFTZfhUy93hDZOM2ffOKZfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uKYMukU4PuUDCcyyVq8814eHougydPbktEVbIO1Fx838qE2KZ7CgK020EGp4G5cMf
	 uDv3KEZ1dY3uHVw7yhY1106wXQaZnwvx/JkAX9O6BASFy8rZhXbQq06i3mvt5PxIP5
	 CijA5UqRwqWhBdkeSnShK4QTIxMeqRZmDt03+X74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Amer <and.amer@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0628/1059] iio: afe: rescale: expose offset if rescaler or source has one
Date: Fri,  4 Dec 2026 19:02:39 +0900
Message-ID: <20261204100700.362096260@linuxfoundation.org>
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

From: Andrea Amer <and.amer@gmail.com>

commit c293f0db308fe76a0a9b0f6674cd2dea149b03aa upstream.

A rescale channel advertises IIO_CHAN_INFO_OFFSET only when its own
offset is non-zero. A child rescale therefore hides a source offset,
and consumers apply raw * scale and drop it, even though
rescale_read_raw() folds the source offset in.

Expose the attribute when either the rescaler or the source channel
provides an offset.

Fixes: a29c3283653b ("iio: afe: rescale: add offset support")
Signed-off-by: Andrea Amer <and.amer@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/afe/iio-rescale.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/iio/afe/iio-rescale.c
+++ b/drivers/iio/afe/iio-rescale.c
@@ -304,7 +304,8 @@ static int rescale_configure_channel(str
 	chan->info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 		BIT(IIO_CHAN_INFO_SCALE);
 
-	if (rescale->offset)
+	if (rescale->offset ||
+	    iio_channel_has_info(schan, IIO_CHAN_INFO_OFFSET))
 		chan->info_mask_separate |= BIT(IIO_CHAN_INFO_OFFSET);
 
 	/*


