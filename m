Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388823;
	b=3StcD7ZdL+Sgb5XqPQMq6GCB8fxMejxikGzBlj+N1sC73SJ+bd+mAgkorgC1C6bCwYQv
	 YnbuHF0n7MihyP2RxuAm+pS/rkqPgHQ2jJ8643Wh/KByISv4Kqd3b7z4IAwUPg/It+QUJ
	 WZ4XL3zvYA8cMD3avOPKMMGxtKP0AxNdhdmLyznTjWjowbMF7og8Cymso8ZUmZZioqyX5
	 M+4rh/bKzNpJaVKs8+TJFh8gjCTCb2VFmyNWyOjU37yaYY/aWWWoO6C47otyGv6RE+ErN
	 TOZvIg1niocmUGVc/61HZL7fgYwagBIyVXzDkLjX9EZ0OiS2LadM+bOiuo3U4SY6ALw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+AR/Dayvlur+RU37fH5F2HvwrhkfrqBu6T6yynK+Lu8=;
	b=clSk2CGWBJNsczZ+dSTlwANdHo1FDQ+y2Ed2N9Pq8nlMRinAJMfaxVk3ENtHJAivTnfV
	 COaqv3B6U6qhvehnoTUMDrcucFS3rmJprDdde1V5FT4gngVM3ePPpju3b4C+ryiqYFYxQ
	 B5kIUN8sNa3FWDbkQce1QQP6VTybL32/RY8tfITBcz/o5XKVnCxUpCsLgWymgdKCm+5yK
	 hyN8hP2pUpmKMPrf7dQLdoVhc9Ubmwp0+cvc0gRU5wnPLjo1zIw6byE7SwlSyermMPhUY
	 KrokM4jxn9s9M7dH3bIqEtct2xWfEvXP0+/WZ17Fv3IEkLXQWPTrSfjfhb5Fh/ijKGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=phtl5W7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF03606A32C;
	Fri,  4 Dec 2026 12:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=phtl5W7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965901F00931;
	Fri,  4 Dec 2026 12:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388823;
	bh=+AR/Dayvlur+RU37fH5F2HvwrhkfrqBu6T6yynK+Lu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=phtl5W7v0w5aafsjlr4+39H8sNJJF/vP+bqmLLtYrvHHYWeoZ6lnFd+xWm0LhaX0v
	 irBUNIRpH5a7mxu6GRcGEUQLFLd5AZeGuku8DYsiZiOuCgnfoQVszAefTR8obbU1Mw
	 TKqHHxMLc5uuAOkNkpQberUrjkgatf4+m/Z7Mkus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Stable@vger.kernel.org,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0766/1059] iio: frequency: admv1013: fix NULL pointer dereference on str
Date: Fri,  4 Dec 2026 19:04:57 +0900
Message-ID: <20261204100703.852386807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Antoniu Miclaus <antoniu.miclaus@analog.com>

commit aac0a51b16700b403a55b67ba495de021db78763 upstream.

When device_property_read_string() fails, str is left uninitialized
but the code falls through to strcmp(str, ...), dereferencing a garbage
pointer. Replace manual read/strcmp with
device_property_match_property_string() and consolidate the SE mode
enums into a single sequential enum, mapping to hardware register
values via a switch consistent with other bitfields in the driver.

Several cleanup patches have been applied to this driver recently so
this will need a manual backport.

Fixes: da35a7b526d9 ("iio: frequency: admv1013: add support for ADMV1013")
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Antoniu Miclaus <antoniu.miclaus@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
[ adapted to 6.1.y: keep strcmp() parsing, fall back on unknown values ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/frequency/admv1013.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/frequency/admv1013.c b/drivers/iio/frequency/admv1013.c
index 5238dfdb1de5d..a274576bc8f3f 100644
--- a/drivers/iio/frequency/admv1013.c
+++ b/drivers/iio/frequency/admv1013.c
@@ -536,26 +536,24 @@ static int admv1013_properties_parse(struct admv1013_state *st)
 	ret = device_property_read_string(&spi->dev, "adi,input-mode", &str);
 	if (ret)
 		st->input_mode = ADMV1013_IQ_MODE;
-
-	if (!strcmp(str, "iq"))
+	else if (!strcmp(str, "iq"))
 		st->input_mode = ADMV1013_IQ_MODE;
 	else if (!strcmp(str, "if"))
 		st->input_mode = ADMV1013_IF_MODE;
 	else
-		return -EINVAL;
+		st->input_mode = ADMV1013_IQ_MODE;
 
 	ret = device_property_read_string(&spi->dev, "adi,quad-se-mode", &str);
 	if (ret)
 		st->quad_se_mode = ADMV1013_SE_MODE_DIFF;
-
-	if (!strcmp(str, "diff"))
+	else if (!strcmp(str, "diff"))
 		st->quad_se_mode = ADMV1013_SE_MODE_DIFF;
 	else if (!strcmp(str, "se-pos"))
 		st->quad_se_mode = ADMV1013_SE_MODE_POS;
 	else if (!strcmp(str, "se-neg"))
 		st->quad_se_mode = ADMV1013_SE_MODE_NEG;
 	else
-		return -EINVAL;
+		st->quad_se_mode = ADMV1013_SE_MODE_DIFF;
 
 	st->reg = devm_regulator_get(&spi->dev, "vcm");
 	if (IS_ERR(st->reg))
-- 
2.53.0



