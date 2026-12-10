Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914535;
	b=q1vmnQSDPINBt0d8KnBDYlu7I0byp5gDsLws6Tc5N869w5pDhgC253H1/0xOPptbA1TI
	 BNIqTBrihbu/I6utpKC3N2ouatpaUk2XisIqpuPEcDspZYkfG46YQ5eF6D+WBnY5uW39l
	 luSB7f3LK/wu39jLbxKxRHrD0U5S+9SkmF7NJCCE6zaUzhNvsrh2QzcTl72KyiaKznS7b
	 MPldqZ5mzq/mu8/WgvOPBpnC29AxJ2yI7GLHd49tTNwq+9YHkuwAhBp4wGU++F3r/oxVC
	 oaTtY7mV8Q363s9lLdP9vfqWKu3iav7fWXiY1mYF5QKM4HITCRdwqw3/I5Oj7crok0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wATP7uZh7Ub5AOZ6u4pkOsANtySIMc4NzyGWlbJVQRo=;
	b=JmSyAuqdhfYdiyXDFZXaypA0dXyq6NLLPHNBy2ifU+C8A90OQHHSxgubk9yFV5KPYJNu
	 VN3H1R7agb88z5eXRKZJ1mIv9BQoykr/S7WTXXqX2S0wRmJjqUBfwLrgNqsT/1p82xLBi
	 da/pzBAZ6hC7vJZS+1cWWjWiqqf8RRhb0bLHIpzMmtx6aAWTfxfYs8LCx676JPSAMN4Ps
	 BcykIvzK8EIXtUXS5fXQZBMsvQJg23PjpkSzYvNKNWPATxWXQ8LeLZuT+aN57nkORMo1E
	 gu8PHQYMcBdmIJuj+TX/mMWCu/xXhy+/h/sawxL6sRpAQIWvxt44VgWrmA6yctXMSFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fJ3G1eaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE23606A32F;
	Thu, 10 Dec 2026 14:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fJ3G1eaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DA41F00A06;
	Thu, 10 Dec 2026 14:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914535;
	bh=wATP7uZh7Ub5AOZ6u4pkOsANtySIMc4NzyGWlbJVQRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fJ3G1eaZhDlKN67vovLnD12OhrHot7XhoaPpob5CYoDmGX1PxcEYgqXyRRfnFCIVA
	 9+HUqlPmbTlsnh9yyNGhtA2pyKYJFdVQ2Z4ddG0pKo7Q8I/shEbOBZkhvxXpEN9CJv
	 5Zixn8C5WyKWb5OmbXQ47gjIH+oczZQvSEmck0C8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 301/592] gpio: avoid undersized array bitmap in get fastpath
Date: Thu, 10 Dec 2026 14:36:12 +0100
Message-ID: <20261210134040.067099314@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 129b8345b5d4c..6fc37b5e2c93d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3156,6 +3156,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
-- 
2.53.0



