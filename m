Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445186;
	b=3JBZ9sFRi04CjKzjjPO+1mO7qT+31kBMf+TdG6aE1HbcTn2ZPfTAna6BdMvvupPSopTk
	 Pa5byUgXVHLJqpgsqttC9Vyal0TqWP4fHE8loQD0uDR+LBl3lrPR0EI0S0k7RKfp7T8CK
	 D1DwMKdvBRUL4SR3RhODwZSOllvZgcOn0Da1EKMAxSKs4/LrTI7E5qXqT367OhEKs7LXe
	 2E8plbG8X6aKQQUBacDXISWz3SoVTdy7VbD+Gh/S0RHAYtZYMstNbxdtkE/CjDsAT1Abx
	 V4om5E5oLyF8CPVZZ2WiSfZH8l6qeEm+B4CpJUy/ADwB3nKLeRCUMOMip/elPNZ7JnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGI+qyxawWtXgJrtBEFjBIPFPAHUNcLLZo0yM2hRL5Q=;
	b=ys4GNcF99P2jELl0TrtXjQn8VTr+CNO8SxM05eqE3o6F/0X7H8U0HzRX48x7OkUjkf6s
	 PcuAvhiTRkuVqraCktwaKTep/F97c1A/4JU0Dmqzj/d52m7So172oQ/e7bOM06+VEm490
	 f0jcd+TYTtkcWvhFR/dn2pskPNy3lfP1mg02EtW9RWQ71fWT/Sohj+gJBvKOV9yz9v5aX
	 FLCV/nV/Z9wr+D1u6FRWWN6w2WLJtLllZLNh185vkUNxofvjeU6+rBllH2m1tqMGXWrLL
	 OflszBmK5XtNY7e9EqbSNgFyQk24bCj3w/OZ+eRUB8ofl8GwZ72ulUI0IOZbfRQpjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kA4tdsp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6861A606A31D;
	Wed, 16 Dec 2026 18:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kA4tdsp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF411F0156F;
	Wed, 16 Dec 2026 18:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445186;
	bh=NGI+qyxawWtXgJrtBEFjBIPFPAHUNcLLZo0yM2hRL5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kA4tdsp6wi0vprctCEN5lVkDU3dGBSNN14VL8fFImKJmrV2v8b8iHtt+L6B5Om4AY
	 P7SiLcNrs+JFNKpwjJ8FBU0ia1AHZ6BjVqmmvFOUchFYGtjrO01kQGGiafJs9HZawa
	 eeMvXWeDQ92e2XkTdPOlyr152lEFIMiXJl2eTie4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 372/540] gpio: avoid undersized array bitmap in get fastpath
Date: Wed, 16 Dec 2026 15:50:29 +0100
Message-ID: <20261216145256.603676995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Changed array_info->gdev->ngpio to array_info->chip->ngpio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 965ae20611fc9..aa215a872243f 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2693,6 +2693,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->chip->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->chip->can_sleep);
-- 
2.53.0



