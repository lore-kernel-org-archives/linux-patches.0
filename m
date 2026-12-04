Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388493;
	b=WHKXV0EKvdH1lJCPDvOBGbxut0cqF4vftPGH0Pjj7SKoT0CEMP6rY37Orbz/A9YI/4k9
	 WKhg95UHxTZieKCfg8H094E3IFebVtiAYPQFo7NPBIcLMBfjrKYmhRjybVl+//SSmVotq
	 gj3mpXoxbR5GyEGuAfQdq1gg/nWuIBrQ25fZoQrxk7GRGjDnN9sb8ZVkboN22IAQPig5l
	 67vXeBfvp64p9Xs9HWEyTfa/luUX/fGMWmEDKd5Xgri7UdKgViH6A6NEyxOA+GrV3XL3q
	 bBwdieZw4e6Tu/ibIBkdy3igiLbSkLhuficxemZWKIUgndmxcYcmTosz9XJjaL+j0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kpKVrdm5PMqlyh1qHxa+iQYf22/7lgZJBS2v1T8SraE=;
	b=Oq1KDK6DQLNm5215U8SLgMkaFov8PWO8Gb3TF2S/OEAnmV1hMzrdwN3SKHUG6OSBlI03
	 waoHRXzy/ANPHmgdHqwLchjyS8wIsuHP9BR63ZCMQqGL0zEblbP2ZLuHZA2ilnntzUdst
	 v4MF9p0LeGQtqcMdM4AMV9/i1EKdQiJurBAgNRdZNiliXUBSTbiBKCHhsYCP0AbOmdSqp
	 lejZGnW8m+2DacljK60Z5SdEZs93cmZ7LeksVaHHXMezbHE6A4q++kgWnqgghtcTKIw3t
	 OdB6O//n1ejaLhUwTVXTihfG35S6T1sqvT63BUfe0IFWwYlIGzXudPI5ru1gvxkyOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WN3vzN/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BEF606A32C;
	Fri,  4 Dec 2026 12:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WN3vzN/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416F71F000CE;
	Fri,  4 Dec 2026 12:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388493;
	bh=kpKVrdm5PMqlyh1qHxa+iQYf22/7lgZJBS2v1T8SraE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WN3vzN/SCOTQv0Eue4c2f6ILEmgoA5h5AUSlCsU0jGKWGChhdCF6/SUV50UgW/pJ3
	 ImVviC57mCxVAkcGrJ1yX62jq9vFsK4MwsDAzmCOxG1pX/ff/0B0+Yvt+tPRAWEEol
	 9JM8s6/wVXO5D8VyLYVtdohk+vDp9rBOW8MlfZ/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Sarmanow <as@discnull.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0638/1059] iio: light: vcnl4035: Fix reversed ALS mode bit
Date: Fri,  4 Dec 2026 19:02:49 +0900
Message-ID: <20261204100700.604908698@linuxfoundation.org>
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

From: Alexander Sarmanow <as@discnull.de>

commit 6bcabc30b89f31e2925647d1ffa5a0e4b7919829 upstream.

According to the datasheet (table 2) the ALS_SD bit behaves the opposite
way the current ALS mode defines are set, writing 0 powers the sensor
and writing 1 shuts it down.

The current driver thinks the ALS is up while it's actually shut down
and it's down when the systems powers it up.

Fixes: 55707294c4eb ("iio: light: Add support for vishay vcnl4035")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Sarmanow <as@discnull.de>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/light/vcnl4035.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/iio/light/vcnl4035.c
+++ b/drivers/iio/light/vcnl4035.c
@@ -46,8 +46,8 @@
 #define VCNL4035_DEV_ID_MASK		GENMASK(7, 0)
 
 /* Default values */
-#define VCNL4035_MODE_ALS_ENABLE	BIT(0)
-#define VCNL4035_MODE_ALS_DISABLE	0x00
+#define VCNL4035_MODE_ALS_ENABLE	0x00
+#define VCNL4035_MODE_ALS_DISABLE	BIT(0)
 #define VCNL4035_MODE_ALS_INT_ENABLE	BIT(1)
 #define VCNL4035_MODE_ALS_INT_DISABLE	0
 #define VCNL4035_DEV_ID_VAL		0x80


