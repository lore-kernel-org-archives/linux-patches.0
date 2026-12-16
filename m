Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443610;
	b=1FFouom5CVwsihc3wlFG/FD2Aw06tM/bQmWh2sbbGwRu+JU7SqTQfJqIiqGEbwUHWEXk
	 5BBfLuSKslwNmVKWeXKD1KFvuDRzy2RERl7LRai5BJjCQPQTBWMHqq3AmCpavMtexWf9R
	 5g4UARZrJ5qMkVTPAI9dpUNo7NR9DmvdNwnVeEy2eoI4249AEvJ94N+nAKPIQY6D0CuJk
	 TzxvuzdtxdgNnCWE1vbAybydfF4KMgdNhxFUMV7Bf7hQ1B4bxVR8+FKUAegYWitoo1+Uo
	 WGrmx6cV3TmuQv2h8VNvamdP/T7K8/cLhSO+4zK3cPECJ0wTPOk2Wwl3n0H5X8brs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e6MaIIIWnH6XVCgJ/Fto6Rk7LjTTDCOS4Tjc5oAh8zI=;
	b=stGYIbFAsSdBD5kcdEZPU3bAA+QgNG5fclCpvUErtSRC8wJ2bKNPiWqhtlh98lYeIhBR
	 BASV19EeuVC92lbD3PeQXeJoNJJhVTcwIUk9zbVzsz+xtBNx9N6TQpg2FsdyjaRRBGvny
	 3tF1U5Bih4DTtA4+JDPa7zX4AnDBnPL8gt7WRXQQAEF9NUtjL+aB43YU6UPxFILuI7eCZ
	 OBk4hitmjy2TTZ0E1rMb1TGX6DwRpSraFZjPIQz52kjoCkmtwfwQKWvXmLQ7bsvq1wE3t
	 bcLKgkXUPa6kATsyaIVE9yTmraTbnd3HlN3/9x/XrmJniHuOqMeQbfKPyOSEvdTpTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GDpWyVcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A4C606A31D;
	Wed, 16 Dec 2026 17:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GDpWyVcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F501F00936;
	Wed, 16 Dec 2026 17:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443610;
	bh=e6MaIIIWnH6XVCgJ/Fto6Rk7LjTTDCOS4Tjc5oAh8zI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GDpWyVczrQGJHP/rW73+gLGLMhc8upSnbMectA505dwTIu7PEvTe/MSExIV/UkQbM
	 1kAEfK8Ce1ClKnsTx1kurgHf6uO0K1znDp/bWOik9pjscGHFW5ahXfRbPI9IhMDcWG
	 LedOoIquT8IKl8p9WkJKafjCs/7AlHU4Opi7B36A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 409/631] gpio: avoid undersized array bitmap in get fastpath
Date: Wed, 16 Dec 2026 15:49:45 +0100
Message-ID: <20261216145304.900871118@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 6b269e14c7e5a..8bd75dea223d8 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2915,6 +2915,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
-- 
2.53.0



