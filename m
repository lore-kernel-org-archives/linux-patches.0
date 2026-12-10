Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912407;
	b=kkI++Cw+X6AadTTvLAZg6QUxXx9NrUOhlNmDyE4lA66qrQyaFhc7gBDLzrMayLfGQOoT
	 jqXbECF/WJsHvC8TEEYI7UxKBlw95YsgZLKRfqjZunsr4t8e2KDcpStupJ9NIG8pSO3nQ
	 82OLDelGVyaOHh8nmz/N4E3AQUiG2ISzbKdZ7ElPdLl2cbcIF/YreHF3Pr5seYJ7Secgv
	 yRWSj/bnHgVv3JJYQcmQxrvukOG9CE1buT2e0DwAEqDtiW+XGpQ/KgTh4PrOJ43J1UOzG
	 4zzupcG6VsQZNEBt/rV2M8pBioIDEPCtu9x/JaN9hwHVZ3rY/HqDv2iUTI1t4iNF90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0WkHW+hF60ib2H3hsor72xS+In3Kd8XnP9ki/eVhH0=;
	b=TxygpCWhXipAgYbJXDpQz0TIfuVZAA8yxFbk6NE20RUScJ6Prd0EpXXx0/FgMJeRYgjK
	 9xWaBU0XaItTV7U8gMwgo31v7aWJ5y2Pbz9SgQ74Na40ogywC8vWj1zdAXvC2tj/17Fo8
	 vPPyq0pmvic4X35h2M1JOMXGIR3weNWEDXxF4bwdvQknaknh0JQduVzZ+/mmkEdHz7vls
	 eEsgQ7xnjtIhP+rVCfCuJGMigLTBreH75GsFflVoqyyIBoFvv/lzVaxnNc0EaVfd/vdMj
	 jiIcejgtYbEFUkdYJ8WaoJgoKKQpDaHqJyUy6ZKyD8tA/ODTyNuOGas9gAPbBs1GKGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKtASZeZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C1606A325;
	Thu, 10 Dec 2026 14:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKtASZeZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F271F00936;
	Thu, 10 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912407;
	bh=r0WkHW+hF60ib2H3hsor72xS+In3Kd8XnP9ki/eVhH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKtASZeZd0jwe5XSo88ylV2pRU4PO7ELgW4J+Ri5Or9fuCvLzo2ZJbryCBnR1HZxm
	 jFcn14Ay68rd2KDZ0v3UBrB4w0oqCa0CPWxjSgaRusrcoraSUTIEacCR61sDSKX83G
	 ivjJid6URmH0mbg2lbwGAfsCVgTMh5o1HFH7paaU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 302/588] gpio: avoid undersized array bitmap in get fastpath
Date: Thu, 10 Dec 2026 14:36:14 +0100
Message-ID: <20261210134039.800136086@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

[ Upstream commit 539b7b053a247ccc6cd2eec6978d794730cd6d64 ]

The array get fast path passes the caller's value bitmap directly to
get_multiple(). The bitmap is sized for the requested array, but
providers such as gpio-sim process it for the entire chip. With a
128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
bitmap_replace() reads and writes two words when the caller has
allocated only one. The second word is accessed even though its mask
is zero.

Use the existing per-chip path when the chip needs more bitmap words
than the caller provides. That path uses a chip-sized temporary bitmap
and copies only the requested values back.

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/179599846717.10686.17869004160600605139.c258-v2@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 5ebd6902fbf46..b9b3a526695eb 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3378,6 +3378,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
-- 
2.53.0



